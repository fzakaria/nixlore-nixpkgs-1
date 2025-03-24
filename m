From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [24.11] libblake3: 1.5.5 -> 1.7.0
Date: Mon, 24 Mar 2025 20:25:28 +0000
Message-ID: <391418.c2749311830@nixpkgs.nixlore.dev>
In-Reply-To: <391418@nixpkgs.nixlore.dev>
References: <391418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391418#issuecomment-2749311830
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into it. Your analysis was 100% spot on, your solution was close. Instead of another SDK version, I had to use the `darwinMinVersionHook` to make it build. See #392846.
