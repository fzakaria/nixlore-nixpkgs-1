From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octodns: init at 1.4.0
Date: Fri, 08 Dec 2023 08:57:52 +0000
Message-ID: <261266.rc1420124800@nixpkgs.nixlore.dev>
In-Reply-To: <261266.patch.87c91fb4b64f@nixpkgs.nixlore.dev>
References: <261266@nixpkgs.nixlore.dev> <261266.patch.87c91fb4b64f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261266#discussion_r1420124800
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/octodns/default.nix b/pkgs/tools/networking/octodns/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +, python
> +, runCommand
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "octodns";
> +  version = "1.4.0";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
