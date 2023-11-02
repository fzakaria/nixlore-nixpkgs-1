From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bellepoule: init at 5.5
Date: Thu, 02 Nov 2023 02:41:19 +0000
Message-ID: <264799.rc1379528165@nixpkgs.nixlore.dev>
In-Reply-To: <264799.r1709359645@nixpkgs.nixlore.dev>
References: <264799@nixpkgs.nixlore.dev> <264799.r1709359645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264799#discussion_r1379528165
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bellepoule/default.nix b/pkgs/applications/misc/bellepoule/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +    GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
> +    GIT_CONFIG_VALUE_0 = "git@github.com:";
> +  });
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [
> +    gcc

```suggestion
```
