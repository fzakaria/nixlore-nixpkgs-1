From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.11] discourse: mark vulnerable
Date: Sat, 24 May 2025 08:13:25 +0000
Message-ID: <397220.rc2105755111@nixpkgs.nixlore.dev>
In-Reply-To: <397220.patch.e795159dc2f8@nixpkgs.nixlore.dev>
References: <397220@nixpkgs.nixlore.dev> <397220.patch.e795159dc2f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397220#discussion_r2105755111
X-GitHub-Login: wolfgangwalther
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

```suggestion
        "Various security issues were fixed in newer releases, but not backported to NixOS 24.11."
```
