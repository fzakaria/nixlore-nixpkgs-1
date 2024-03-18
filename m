From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rockcraft: init at 1.2.2
Date: Mon, 18 Mar 2024 09:16:54 +0000
Message-ID: <295646.rc1528149228@nixpkgs.nixlore.dev>
In-Reply-To: <295646.r1942360768@nixpkgs.nixlore.dev>
References: <295646@nixpkgs.nixlore.dev> <295646.r1942360768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295646#discussion_r1528149228
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/craft-application_1/default.nix b/pkgs/development/python-modules/craft-application_1/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "canonical";
> +    repo = "craft-application";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-CXZEWVoE66dlQJp4G8tinufjyaDJaH1Muxz/qd/81oA=";

```suggestion
    hash = "sha256-CXZEWVoE66dlQJp4G8tinufjyaDJaH1Muxz/qd/81oA=";
```
