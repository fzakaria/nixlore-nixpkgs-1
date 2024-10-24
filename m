From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepsource: init at 0.8.6
Date: Thu, 24 Oct 2024 07:38:42 +0000
Message-ID: <324286.rc1814434177@nixpkgs.nixlore.dev>
In-Reply-To: <324286.patch.75d4c782597e@nixpkgs.nixlore.dev>
References: <324286@nixpkgs.nixlore.dev> <324286.patch.75d4c782597e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324286#discussion_r1814434177
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deepsource/package.nix b/pkgs/by-name/de/deepsource/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "DeepSourceCorp";
> +    repo = "cli";
> +    rev = "v${version}";
> +    hash = "sha256-6uNb4cQVerrlW/eUkjmlO1i1YKYX3qaVdo0i5cczt+I=";
> +  };
> +
> +  doCheck = false;
> +  doInstallCheck = true;

```suggestion
```
