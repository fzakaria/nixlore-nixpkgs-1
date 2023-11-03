From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint: fix flask compatibility
Date: Fri, 03 Nov 2023 00:35:34 +0000
Message-ID: <264650.rc1380924226@nixpkgs.nixlore.dev>
In-Reply-To: <264650.patch.6c88874fcbef@nixpkgs.nixlore.dev>
References: <264650@nixpkgs.nixlore.dev> <264650.patch.6c88874fcbef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264650#discussion_r1380924226
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -16,6 +17,30 @@ let
>      self = py;
>      packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) (
>        [
> +        (
> +          # Due to flask > 2.3 the login will not work

Please create/find a relevant issue upstream and link to it.
