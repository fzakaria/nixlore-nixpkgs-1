From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] home-assistant: 2024.5.5 -> 2024.6.0
Date: Fri, 07 Jun 2024 01:19:30 +0000
Message-ID: <317573.rc1630496146@nixpkgs.nixlore.dev>
In-Reply-To: <317573.patch.0ff3189a2002@nixpkgs.nixlore.dev>
References: <317573@nixpkgs.nixlore.dev> <317573.patch.0ff3189a2002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317573#discussion_r1630496146
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/stubs.nix b/pkgs/servers/home-assistant/stubs.nix
> @@ -8,7 +8,7 @@
>  
>  buildPythonPackage rec {
>    pname = "homeassistant-stubs";
> -  version = "2024.5.5";
> +  version = "2024.6.0";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
