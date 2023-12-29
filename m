From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Fri, 29 Dec 2023 01:54:36 +0000
Message-ID: <277394.rc1437946620@nixpkgs.nixlore.dev>
In-Reply-To: <277394@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1437946620
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backgroundremover/default.nix b/pkgs/development/python-modules/backgroundremover/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "backgroundremover";
> +
> +  version = "0.2.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-YAiPwI7YCTIDJxgzEoVCT/6htRemcVuvfj2lVS3dlks=";

```suggestion
    hash = "sha256-YAiPwI7YCTIDJxgzEoVCT/6htRemcVuvfj2lVS3dlks=";
```
