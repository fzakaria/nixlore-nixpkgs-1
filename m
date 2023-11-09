From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keym: init at unstable-2022-07-10
Date: Thu, 09 Nov 2023 21:03:06 +0000
Message-ID: <264430.rc1388580570@nixpkgs.nixlore.dev>
In-Reply-To: <264430@nixpkgs.nixlore.dev>
References: <264430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264430#discussion_r1388580570
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/keym/default.nix b/pkgs/tools/inputmethods/keym/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "keym";
> +  version = "unstable-2022-07-10";
> +
> +  src = fetchFromGitHub {
> +    owner = "cwkx";
> +    repo = pname;
> +    rev = "67a6d39d45e17221353e06c39283b5636b46d25c";
> +    sha256 = "sha256-v2eS7un2ABnpWBwuKq+0CeLX8ivtlNUjM2jRboKumOE=";

```suggestion
    hash = "sha256-v2eS7un2ABnpWBwuKq+0CeLX8ivtlNUjM2jRboKumOE=";
```
