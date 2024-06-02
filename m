From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: simplify the service's ExecStart line
Date: Sun, 02 Jun 2024 06:24:52 +0000
Message-ID: <316500.rc1623336172@nixpkgs.nixlore.dev>
In-Reply-To: <316500.rc1623305311@nixpkgs.nixlore.dev>
References: <316500@nixpkgs.nixlore.dev> <316500.rc1623305311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316500#discussion_r1623336172
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
> @@ -70,8 +69,7 @@ in
>        description = "Emacs: the extensible, self-documenting text editor";
>  
>        serviceConfig = {
> -        Type = "forking";

Done
