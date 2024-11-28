From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Thu, 28 Nov 2024 18:04:36 +0000
Message-ID: <359718.rc1862564493@nixpkgs.nixlore.dev>
In-Reply-To: <359718.patch.1d597d43aaa6@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.patch.1d597d43aaa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1862564493
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/agentops/default.nix b/pkgs/development/python-modules/agentops/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    termcolor
> +    pyyaml
> +  ];
> +  doCheck = true;
> +  pythonImportsCheck = [ "agentops" ];
> +  meta = {
> +    description = "AgentOps helps developers build, evaluate, and monitor AI agents.";
> +    downloadPage = "https://github.com/AgentOps-AI/agentops/releases";

```suggestion
    changelog = "https://github.com/AgentOps-AI/agentops/releases/tag/${version}";
```

Please edit all `downloadPage` entries to be like this.
