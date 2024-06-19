From: "Aman9das" <Aman9das@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: unpin electron
Date: Wed, 19 Jun 2024 13:08:40 +0000
Message-ID: <320862.rc1646176781@nixpkgs.nixlore.dev>
In-Reply-To: <320862.rc1646171131@nixpkgs.nixlore.dev>
References: <320862@nixpkgs.nixlore.dev> <320862.rc1646171131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320862#discussion_r1646176781
X-GitHub-Login: Aman9das
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -4,7 +4,7 @@
>  , appimageTools
>  , makeWrapper
>  # graphs will not sync without matching upstream's major electron version
> -, electron_27
> +, electron_28

Hello that's a good idea.. so I'm new as i understand we should define the electron version at the top.
