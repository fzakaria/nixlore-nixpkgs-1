From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-release-cli: init at 0.18.0
Date: Thu, 04 Jul 2024 20:51:54 +0000
Message-ID: <323147.rc1666057409@nixpkgs.nixlore.dev>
In-Reply-To: <323147.rc1665915749@nixpkgs.nixlore.dev>
References: <323147@nixpkgs.nixlore.dev> <323147.rc1665915749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323147#discussion_r1666057409
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-release-cli/package.nix b/pkgs/by-name/gi/gitlab-release-cli/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-CCSice/uMf2OfFNEpwwhX6A0wrSsC1v9XWEhAAwQRso=";
> +  };
> +
> +  vendorHash = "sha256-UwDMRsWbk8rEv2d5FssIzCLby68YZULoxd3/JGLsCQU=";
> +
> +  meta = {
> +    description = "GitLab toolset to create, retrieve and update releases";

I'm not sure what the difference is between this change and the previous one. It even seems a bit more verbose
