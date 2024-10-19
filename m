From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerospace: 0.14.2-Beta -> 0.15.2-Beta
Date: Sat, 19 Oct 2024 18:26:17 +0000
Message-ID: <349798.rc1807444168@nixpkgs.nixlore.dev>
In-Reply-To: <349798.patch.8206ed35e5b7@nixpkgs.nixlore.dev>
References: <349798@nixpkgs.nixlore.dev> <349798.patch.8206ed35e5b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349798#discussion_r1807444168
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix

I've just noticed I've committed a little mistake in my original PR
the hash isn't correctly checked as i've used `hash` instead of `sha256`
could you replace the hash line with: 
```
sha256 = "sha256-jOSUtVSiy/S4nsgvfZZqZjxsppqNi90edn8rcTa+pFQ=";
```
(the sha256 is already updated for the 0.15.2-Beta)
thxx
