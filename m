From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copier: 9.4.1 -> 9.6.0
Date: Sun, 20 Apr 2025 16:27:09 +0000
Message-ID: <400206.rc2051760507@nixpkgs.nixlore.dev>
In-Reply-To: <400206.patch.49b871aab8fa@nixpkgs.nixlore.dev>
References: <400206@nixpkgs.nixlore.dev> <400206.patch.49b871aab8fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400206#discussion_r2051760507
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copier/package.nix b/pkgs/by-name/co/copier/package.nix
> @@ -49,16 +49,14 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>  
> -  makeWrapperArgs = [
> -    "--suffix PATH : ${lib.makeBinPath [ git ]}"
> -  ];
> +  makeWrapperArgs = [ "--suffix PATH : ${lib.makeBinPath [ git ]}" ];
>  
> -  meta = with lib; {
> +  meta = {

I'm surious why these changes here.
