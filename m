From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teamspeak_client: update pluginsdk
Date: Sat, 28 Sep 2024 08:19:43 +0000
Message-ID: <344608.rc1779442496@nixpkgs.nixlore.dev>
In-Reply-To: <344608.patch.fa3a54cd0701@nixpkgs.nixlore.dev>
References: <344608@nixpkgs.nixlore.dev> <344608.patch.fa3a54cd0701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344608#discussion_r1779442496
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
> @@ -114,43 +161,45 @@ stdenv.mkDerivation rec {
> [...]
> -TeamSpeak then you are more than welcome to distribute it.
> -
> -Thank you,
> +  License issues:
> +  Date: Mon, 10 Dec 2007 19:55:16 -0500
> +  From: TeamSpeak Sales <sales@tritoncia.com>
> +  To: 'Marc Weber' <marco-oweber@gmx.de>
> +  Subject: RE: teamspeak on nix?

Could you move this to a separate .txt file and merely reference it here so that it doesn't get mangled by any future formatting?
