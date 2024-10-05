From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/minidlna: refactor
Date: Sat, 05 Oct 2024 01:29:46 +0000
Message-ID: <344018.rc1788458389@nixpkgs.nixlore.dev>
In-Reply-To: <344018.patch.cf63529fc55b@nixpkgs.nixlore.dev>
References: <344018@nixpkgs.nixlore.dev> <344018.patch.cf63529fc55b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344018#discussion_r1788458389
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
> @@ -1,41 +1,19 @@
> [...]
>  
>    options.services.minidlna.settings = lib.mkOption {
>      default = {};
> -    description = ''
> -      The contents of MiniDLNA's configuration file.
> -      When the service is activated, a basic template is generated from the current options opened here.
> -    '';
> +    description = "";

why blank?
