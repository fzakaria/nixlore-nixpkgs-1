From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: use `enableUnfree` in name + description
Date: Fri, 21 Jun 2024 22:11:15 +0000
Message-ID: <321405.rc1649467348@nixpkgs.nixlore.dev>
In-Reply-To: <321405.rc1649462527@nixpkgs.nixlore.dev>
References: <321405@nixpkgs.nixlore.dev> <321405.rc1649462527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321405#discussion_r1649467348
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -63,52 +60,53 @@ buildDotnetModule rec {
> [...]
> +            touch $out
> +          ''
> +        )
> +        {
> +          serve = "";
> +          help = "--help";
> +          associate-nxm = "associate-nxm";
> +          list-tools = "list-tools";

Interesting, I actually felt like this abstraction _simplified_ things rather than adding complexity. But it's not a necessary change.
