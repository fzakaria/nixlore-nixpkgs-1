From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pyperf: 2.6.1 -> 2.6.2
Date: Mon, 13 Nov 2023 16:15:35 +0000
Message-ID: <267236.rc1391338453@nixpkgs.nixlore.dev>
In-Reply-To: <267236.patch.7307524663ee@nixpkgs.nixlore.dev>
References: <267236@nixpkgs.nixlore.dev> <267236.patch.7307524663ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267236#discussion_r1391338453
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyperf/default.nix b/pkgs/development/python-modules/pyperf/default.nix
> @@ -1,30 +1,26 @@
> [...]
> +  format = "pyproject";
>  
>    disabled = pythonOlder "3.7";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-Fxrqabjv3mEhDlEhZth2Tndlqcdni3aAUhdLAfNJ8kc=";
> +     sha256 = "sha256-ZNj63OanT0ePKYMsHqoqBIVmVev/FyktUjf8gxfDo8U=";

```suggestion
     hash = "sha256-ZNj63OanT0ePKYMsHqoqBIVmVev/FyktUjf8gxfDo8U=";
```
