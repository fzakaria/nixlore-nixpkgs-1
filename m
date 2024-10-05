From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/minidlna: refactor
Date: Sat, 05 Oct 2024 01:31:40 +0000
Message-ID: <344018.rc1788458619@nixpkgs.nixlore.dev>
In-Reply-To: <344018.patch.cf63529fc55b@nixpkgs.nixlore.dev>
References: <344018@nixpkgs.nixlore.dev> <344018.patch.cf63529fc55b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344018#discussion_r1788458619
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
> @@ -88,6 +65,11 @@ in
>          example = "general,artwork,database,inotify,scanner,metadata,http,ssdp,tivo=warn";
>          description = "Defines the type of messages that should be logged and down to which level of importance.";
>        };
> +      options.enable_subtitles = lib.mkOption {

this should be in a separate commit because it isn't a refactor
