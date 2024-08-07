From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.somweb: init at 1.1.0
Date: Wed, 07 Aug 2024 19:58:52 +0000
Message-ID: <332967.rc1707794773@nixpkgs.nixlore.dev>
In-Reply-To: <332967.patch.b19db05d452e@nixpkgs.nixlore.dev>
References: <332967@nixpkgs.nixlore.dev> <332967.patch.b19db05d452e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332967#discussion_r1707794773
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/somweb/default.nix b/pkgs/servers/home-assistant/custom-components/somweb/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = "home-assistant-component-somweb";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-anOcpaGeblFVaP2EFVuxx1EuXnNgxy/QoYqvYJMv1Fo=";
> +  };
> +
> +  propagatedBuildInputs = [ somweb ];

```suggestion
  dependencies = [ somweb ];
```
