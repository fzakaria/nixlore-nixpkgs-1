From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.midea_ac_lan: add missed dependency
Date: Sat, 02 Nov 2024 21:03:07 +0000
Message-ID: <353216.rc1826822624@nixpkgs.nixlore.dev>
In-Reply-To: <353216.patch.4743ca821801@nixpkgs.nixlore.dev>
References: <353216@nixpkgs.nixlore.dev> <353216.patch.4743ca821801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353216#discussion_r1826822624
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix b/pkgs/servers/home-assistant/custom-components/midea_ac_lan/package.nix
> @@ -15,6 +16,10 @@ buildHomeAssistantComponent rec {
>      hash = "sha256-xTnbA4GztHOE61QObEJbzUSdbuSrhbcJ280DUDdM+n4=";
>    };
>  
> +  propagatedBuildInputs = [
> +    pycryptodome
> +  ];

```suggestion
  dependencies = [ pycryptodome ];
```
