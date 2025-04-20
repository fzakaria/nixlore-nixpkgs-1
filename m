From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.benqprojector: init at 0.1.3
Date: Sun, 20 Apr 2025 03:29:10 +0000
Message-ID: <400094.rc2051625695@nixpkgs.nixlore.dev>
In-Reply-To: <400094.patch.27eab49a9e75@nixpkgs.nixlore.dev>
References: <400094@nixpkgs.nixlore.dev> <400094.patch.27eab49a9e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400094#discussion_r2051625695
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/benqprojector/package.nix b/pkgs/servers/home-assistant/custom-components/benqprojector/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = "homeassistant-benqprojector";
> +    tag = version;
> +    hash = "sha256-iAFmXL10QqudECsS9u9w7KBETzu9aWCg1EBbFR1ff+o=";
> +  };
> +
> +  propagatedBuildInputs = [ benqprojector ];

```suggestion
  dependencies = [ benqprojector ];
```
