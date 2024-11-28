From: "AJChapman" <AJChapman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Thu, 28 Nov 2024 23:06:32 +0000
Message-ID: <359718.rc1862746843@nixpkgs.nixlore.dev>
In-Reply-To: <359718.rc1862564493@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.rc1862564493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1862746843
X-GitHub-Login: AJChapman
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

You've changed `downloadPage` to `changelog`. Was that deliberate? I'm going to assume not. Will change the `downloadPage` entries as you suggest without changing them to be `changelog` entries.
