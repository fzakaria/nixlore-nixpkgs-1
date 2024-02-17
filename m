From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: 2024.2.1 -> 2024.2.2
Date: Sat, 17 Feb 2024 05:37:24 +0000
Message-ID: <289376.rc1493228468@nixpkgs.nixlore.dev>
In-Reply-To: <289376.patch.533f6493165d@nixpkgs.nixlore.dev>
References: <289376@nixpkgs.nixlore.dev> <289376.patch.533f6493165d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289376#discussion_r1493228468
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/stubs.nix b/pkgs/servers/home-assistant/stubs.nix
> @@ -8,7 +8,7 @@
>  
>  buildPythonPackage rec {
>    pname = "homeassistant-stubs";
> -  version = "2024.2.1";
> +  version = "2024.2.2";
>    format = "pyproject";

```suggestion
  pyproject = true;
```
