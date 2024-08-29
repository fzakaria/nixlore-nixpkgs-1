From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.solis-sensor: init at 3.6.0
Date: Thu, 29 Aug 2024 14:27:55 +0000
Message-ID: <338150.rc1736338907@nixpkgs.nixlore.dev>
In-Reply-To: <338150.patch.f7b65f2290ee@nixpkgs.nixlore.dev>
References: <338150@nixpkgs.nixlore.dev> <338150.patch.f7b65f2290ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338150#discussion_r1736338907
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/solis-sensor/default.nix b/pkgs/servers/home-assistant/custom-components/solis-sensor/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  domain = "solis";
> +  version = "3.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hultenvp";
> +    repo = "solis-sensor";
> +    rev = "v${version}";
> +    sha256 = "sha256-DIUhUN1UfyXptaldJBsQEsImEnQqi4zFFKp70yXxDSk=";

```suggestion
    hash = "sha256-DIUhUN1UfyXptaldJBsQEsImEnQqi4zFFKp70yXxDSk=";
```
