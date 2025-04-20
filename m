From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] home-assistant: 2025.4.2 -> 2025.4.3
Date: Sun, 20 Apr 2025 14:19:38 +0000
Message-ID: <400270.rc2051734751@nixpkgs.nixlore.dev>
In-Reply-To: <400270.patch.19254bd10a1e@nixpkgs.nixlore.dev>
References: <400270@nixpkgs.nixlore.dev> <400270.patch.19254bd10a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400270#discussion_r2051734751
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix b/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix
> @@ -18,7 +18,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pytest-homeassistant-custom-component";
> -  version = "0.13.233";
> +  version = "0.13.235";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.12";

```suggestion
  disabled = pythonOlder "3.13";
```
