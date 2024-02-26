From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-instafix: init at 0.2.1
Date: Mon, 26 Feb 2024 21:33:21 +0000
Message-ID: <275402.rc1503327595@nixpkgs.nixlore.dev>
In-Reply-To: <275402.patch.6cabf8e212d0@nixpkgs.nixlore.dev>
References: <275402@nixpkgs.nixlore.dev> <275402.patch.6cabf8e212d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275402#discussion_r1503327595
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-instafix/package.nix b/pkgs/by-name/gi/git-instafix/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/git-instafix --prefix PATH : ${lib.makeBinPath [ git ]}
> +  '';
> +
> +  meta = {
> +    description = "Quickly fix up an old commit using your currently-staged changes.";

```suggestion
    description = "Quickly fix up an old commit using your currently-staged changes";
```
