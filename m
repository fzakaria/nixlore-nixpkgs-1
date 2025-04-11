From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.11] discourse: mark vulnerable
Date: Fri, 11 Apr 2025 18:21:24 +0000
Message-ID: <397220.rc2040085924@nixpkgs.nixlore.dev>
In-Reply-To: <397220.patch.e795159dc2f8@nixpkgs.nixlore.dev>
References: <397220@nixpkgs.nixlore.dev> <397220.patch.e795159dc2f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397220#discussion_r2040085924
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
> @@ -444,6 +444,12 @@ let
>        maintainers = with maintainers; [ talyz ];
>        license = licenses.gpl2Plus;
>        description = "Discourse is an open source discussion platform";
> +      knownVulnerabilities = [
> +        "Various security issues were fixed in newer releases that cannot be backported to NixOS 24.11."

This should say that it hasn't been maintained and that's why there has been no backport. There could be one, it's just that simply nobody bothered.
