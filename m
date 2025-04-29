From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Tue, 29 Apr 2025 10:41:35 +0000
Message-ID: <402086.c2838283624@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#issuecomment-2838283624
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I guess a bodge solution might be `doCheck = !(stdenv.hostPlatform.isDarwin);` for now?
