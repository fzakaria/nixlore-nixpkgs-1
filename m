From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glitchtip: add symbolic to packageOverrides
Date: Sat, 19 Apr 2025 20:17:12 +0000
Message-ID: <400159.rc2051572376@nixpkgs.nixlore.dev>
In-Reply-To: <400159.patch.330b4b942ef4@nixpkgs.nixlore.dev>
References: <400159@nixpkgs.nixlore.dev> <400159.patch.330b4b942ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400159#discussion_r2051572376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
> @@ -13,6 +15,24 @@ let
>      packageOverrides = final: prev: {
>        django = final.django_5;
>        django-extensions = prev.django-extensions.overridePythonAttrs { doCheck = false; };

Side quest: I removed this in paperless-ngx recently. Maybe it is no longer required?
