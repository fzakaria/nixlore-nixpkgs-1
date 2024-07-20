From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: 3.0 -> 6.0
Date: Sat, 20 Jul 2024 17:45:07 +0000
Message-ID: <328308.c2241241754@nixpkgs.nixlore.dev>
In-Reply-To: <328308@nixpkgs.nixlore.dev>
References: <328308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328308#issuecomment-2241241754
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The C++20 reliance in the latest versions is causing complications with Darwin and aarch64-linux because apparently the build fails due to lack of `bit`, `filesystem` headers etc. I still need to investigate this but in the mean time I'm putting it into draft.
