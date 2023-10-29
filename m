From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/bitcraze: init, cfclient: init at 2023.6
Date: Sun, 29 Oct 2023 00:48:50 +0000
Message-ID: <263132.rc1375340478@nixpkgs.nixlore.dev>
In-Reply-To: <263132.patch.36d891887787@nixpkgs.nixlore.dev>
References: <263132@nixpkgs.nixlore.dev> <263132.patch.36d891887787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263132#discussion_r1375340478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfclient/default.nix b/pkgs/development/python-modules/cfclient/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  version = "2023.6";
> +  format = "setuptools";
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "bitcraze";
> +    repo = "crazyflie-clients-python";
> +    rev = "${version}";

```suggestion
    rev = version;
```
