From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retrospy: fix icon resolution
Date: Sun, 12 May 2024 23:59:00 +0000
Message-ID: <311127.rc1597745213@nixpkgs.nixlore.dev>
In-Reply-To: <311127.patch.5bb1386bb541@nixpkgs.nixlore.dev>
References: <311127@nixpkgs.nixlore.dev> <311127.patch.5bb1386bb541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311127#discussion_r1597745213
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retrospy/package.nix b/pkgs/by-name/re/retrospy/package.nix
> @@ -59,7 +67,6 @@ buildDotnetModule {
>  
>    postInstall = ''
>      mkdir -p $out/share/retrospy

Is the directory still necessary, if nothing is copied in it?
