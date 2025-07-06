From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: remove expipiplus1
Date: Sun, 06 Jul 2025 11:18:44 +0000
Message-ID: <354409.rc2188192960@nixpkgs.nixlore.dev>
In-Reply-To: <354409.patch.e13442246591@nixpkgs.nixlore.dev>
References: <354409@nixpkgs.nixlore.dev> <354409.patch.e13442246591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354409#discussion_r2188192960
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
> @@ -449,7 +449,6 @@ with lib.maintainers;
>    haskell = {
>      members = [
>        cdepillabout
> -      expipiplus1
>        maralorn
>        ncfavier
>        sternenseemann

It seems like this change has not been reflected in the Nixos/haskell team memberships: https://github.com/orgs/NixOS/teams/haskell

(same for @peti who is a member of the GitHub team, but not mentioned in the `team-list.nix` file)

@maralorn @sternenseemann is that on purpose? I think we should sync the two lists, in either direction.
