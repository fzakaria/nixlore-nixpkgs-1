From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: Add adaptive_lighting custom component
Date: Mon, 20 Nov 2023 22:10:07 +0000
Message-ID: <268756.rc1399812803@nixpkgs.nixlore.dev>
In-Reply-To: <268756.r1740790519@nixpkgs.nixlore.dev>
References: <268756@nixpkgs.nixlore.dev> <268756.r1740790519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268756#discussion_r1399812803
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/adaptive-lighting/default.nix b/pkgs/servers/home-assistant/custom-components/adaptive-lighting/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "adaptive-lighting";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-AZsloE1vNQ9o2pg878J6I5qYXyI4fqYEvr18SrTocWo=";
> +  };
> +
> +  propagatedBuildInputs = with home-assistant.python.pkgs; [
> +    ulid-transform
> +  ];

```suggestion
  propagatedBuildInputs = [
    ulid-transform
  ];
```
