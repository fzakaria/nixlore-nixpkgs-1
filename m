From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capslock: init at 0.1.1
Date: Sat, 06 Jan 2024 09:34:08 +0000
Message-ID: <278968.rc1443670670@nixpkgs.nixlore.dev>
In-Reply-To: <278968.patch.28665e1e5e6b@nixpkgs.nixlore.dev>
References: <278968@nixpkgs.nixlore.dev> <278968.patch.28665e1e5e6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278968#discussion_r1443670670
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capslock/package.nix b/pkgs/by-name/ca/capslock/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  CGO_ENABLED = "0";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {

Makes the inner attributes less verbose.
```suggestion
  meta = with lib; {
```
