From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.mediatomb: fix vlc reference
Date: Tue, 17 Sep 2024 20:30:02 +0000
Message-ID: <341865.rc1763978911@nixpkgs.nixlore.dev>
In-Reply-To: <341865.patch.7960660f55ff@nixpkgs.nixlore.dev>
References: <341865@nixpkgs.nixlore.dev> <341865.patch.7960660f55ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341865#discussion_r1763978911
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -36,7 +36,6 @@ let
>          <transcode mimetype="video/x-flv" using="vlcmpeg" />
>          <transcode mimetype="application/ogg" using="vlcmpeg" />
>          <transcode mimetype="audio/ogg" using="ogg2mp3" />
> -        <transcode mimetype="audio/x-flac" using="oggflac2raw"/>

Is the removal of this line intended? If so please split it into its own commit.
