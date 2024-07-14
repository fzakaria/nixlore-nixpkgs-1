From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird-128: init at 128.0esr (+refactor)
Date: Sun, 14 Jul 2024 04:51:53 +0000
Message-ID: <326873.rc1677019422@nixpkgs.nixlore.dev>
In-Reply-To: <326873.patch.dd0e1ee3fd55@nixpkgs.nixlore.dev>
References: <326873@nixpkgs.nixlore.dev> <326873.patch.dd0e1ee3fd55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326873#discussion_r1677019422
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/update.nix b/pkgs/applications/networking/mailreaders/thunderbird/update.nix
> @@ -3,5 +3,5 @@
>  }@args:
>  
>  callPackage ../../browsers/firefox/update.nix ({
> -  baseUrl = "http://archive.mozilla.org/pub/thunderbird/releases/";
> +  baseUrl = "https://archive.mozilla.org/pub/thunderbird/releases/";
>  } // (builtins.removeAttrs args ["callPackage"]))

Unrelated to this patch: why this line?!
