From: "kilimnik" <kilimnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-release-cli: init at 0.18.0
Date: Thu, 04 Jul 2024 08:12:15 +0000
Message-ID: <323147.rc1665315458@nixpkgs.nixlore.dev>
In-Reply-To: <323147.rc1665112016@nixpkgs.nixlore.dev>
References: <323147@nixpkgs.nixlore.dev> <323147.rc1665112016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323147#discussion_r1665315458
X-GitHub-Login: kilimnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-release-cli/package.nix b/pkgs/by-name/gi/gitlab-release-cli/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "release-cli";
> +    rev = "v${version}";
> +    sha256 = "sha256-CCSice/uMf2OfFNEpwwhX6A0wrSsC1v9XWEhAAwQRso=";
> +  };
> +
> +  vendorHash = "sha256-UwDMRsWbk8rEv2d5FssIzCLby68YZULoxd3/JGLsCQU=";
> +
> +  meta = with lib; {

What's the reasoning, of why this should be avoided?
