From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haven: init at 1.0.5
Date: Fri, 21 Feb 2025 14:15:14 +0000
Message-ID: <383897.rc1965543287@nixpkgs.nixlore.dev>
In-Reply-To: <383897.patch.415f5645e2d9@nixpkgs.nixlore.dev>
References: <383897@nixpkgs.nixlore.dev> <383897.patch.415f5645e2d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383897#discussion_r1965543287
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haven/package.nix b/pkgs/by-name/ha/haven/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "haven";
> +  version = "1.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "bitvora";
> +    repo = "haven";
> +    rev = "v${version}";
> +    sha256 = "sha256-rSycrHW53TgqbsfgaRn3492EWtpu440GtbegozqnzMQ=";

```suggestion
    tag = "v${version}";
    hash = "sha256-rSycrHW53TgqbsfgaRn3492EWtpu440GtbegozqnzMQ=";
```
