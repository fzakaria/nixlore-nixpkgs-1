From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ani-skip: init at 1.0.1
Date: Tue, 03 Sep 2024 08:36:04 +0000
Message-ID: <339027.rc1741660618@nixpkgs.nixlore.dev>
In-Reply-To: <339027.patch.268db320794c@nixpkgs.nixlore.dev>
References: <339027@nixpkgs.nixlore.dev> <339027.patch.268db320794c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339027#discussion_r1741660618
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ani-skip/package.nix b/pkgs/by-name/an/ani-skip/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +stdenvNoCC.mkDerivation (final: {
> +  pname = "ani-skip";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "synacktraa";
> +    repo = "ani-skip";
> +    rev = final.version;

```suggestion
    rev = "refs/tags/${final.version};
```

For the sake of being explicit.
