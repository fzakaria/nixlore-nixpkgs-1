From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discourse: 3.4.2 -> 3.4.3
Date: Wed, 14 May 2025 20:23:52 +0000
Message-ID: <406893.rc2089685393@nixpkgs.nixlore.dev>
In-Reply-To: <406893.r2841417155@nixpkgs.nixlore.dev>
References: <406893@nixpkgs.nixlore.dev> <406893.r2841417155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406893#discussion_r2089685393
X-GitHub-Login: leona-ya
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

`discourse-solved` is now broken (found with `discourseAllPlugins`). It works with the previous revision.

Not sure if we're misinterpreting the `.discourse-compatibility` files.
