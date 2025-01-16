From: "AJChapman" <AJChapman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Thu, 16 Jan 2025 23:09:25 +0000
Message-ID: <359718.rc1919352049@nixpkgs.nixlore.dev>
In-Reply-To: <359718.rc1869524403@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.rc1869524403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1919352049
X-GitHub-Login: AJChapman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crewai-tools/default.nix b/pkgs/development/python-modules/crewai-tools/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  disabled = pythonOlder "3.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "crewAIInc";
> +    repo = "crewAI-tools";
> +    # Note: There are no tagged releases yet so we just use the latest revision
> +    rev = "03f77f0"; # "refs/tags/${version}";

I have now asked upstream to add tags: https://github.com/crewAIInc/crewAI-tools/issues/190
