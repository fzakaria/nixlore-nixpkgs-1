From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: unpin electron
Date: Wed, 19 Jun 2024 13:04:36 +0000
Message-ID: <320862.rc1646171354@nixpkgs.nixlore.dev>
In-Reply-To: <320862@nixpkgs.nixlore.dev>
References: <320862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320862#discussion_r1646171354
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -59,7 +59,7 @@ in {
>  
>    postFixup = ''
>      # set the env "LOCAL_GIT_DIRECTORY" for dugite so that we can use the git in nixpkgs
> -    makeWrapper ${electron_27}/bin/electron $out/bin/${pname} \
> +    makeWrapper ${electron_28}/bin/electron $out/bin/${pname} \

```suggestion
    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
```
