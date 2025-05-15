From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discourse: 3.4.2 -> 3.4.3
Date: Thu, 15 May 2025 18:43:14 +0000
Message-ID: <406893.rc2091774288@nixpkgs.nixlore.dev>
In-Reply-To: <406893.rc2089685393@nixpkgs.nixlore.dev>
References: <406893@nixpkgs.nixlore.dev> <406893.rc2089685393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406893#discussion_r2091774288
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/plugins/discourse-solved/default.nix b/pkgs/servers/web-apps/discourse/plugins/discourse-solved/default.nix
> @@ -9,8 +9,8 @@ mkDiscoursePlugin {
>    src = fetchFromGitHub {
>      owner = "discourse";
>      repo = "discourse-solved";
> -    rev = "e82c6ae1ca38ccebb34669148f8de93a3028906e";
> -    sha256 = "sha256-KwpBCk4fjkZlSzgtc0OXvQupPd+aPb9nONyyALpEZhg=";
> +    rev = "4f0234f5be3aaa77db277e0f224cd9750d2713cd";

Rolled back the discourse-solved update. If you know what needs to be changed in the updater, please make the change.
