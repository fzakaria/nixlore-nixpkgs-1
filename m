From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update environment helpers in dockerTools docs, add fakeNss section
Date: Thu, 08 Feb 2024 15:30:59 +0000
Message-ID: <285223.rc1483170716@nixpkgs.nixlore.dev>
In-Reply-To: <285223.rc1472587839@nixpkgs.nixlore.dev>
References: <285223@nixpkgs.nixlore.dev> <285223.rc1472587839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285223#discussion_r1483170716
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -902,102 +902,192 @@ The `name` argument is the name of the derivation output, which defaults to `fro
> [...]
> +  name = "env-helpers";
> +  tag = "latest";
>  
> -  fakeRootCommands = ''
> -    ${pkgs.dockerTools.shadowSetup}
> -  '';
> -  enableFakechroot = true;
> +  contents = [

It seems fine to me, let's merge this for now and improve the section with future PRs :)
