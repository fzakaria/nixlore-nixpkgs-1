From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plex: access to media libraries not working anymore
Date: Sat, 25 May 2024 07:40:11 +0000
Message-ID: <313879.c2131075518@nixpkgs.nixlore.dev>
In-Reply-To: <313879@nixpkgs.nixlore.dev>
References: <313879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313879#issuecomment-2131075518
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Think you may also be able alter this setting on your system by something like
> 
> ```
> systemd.services.plex.serviceConfig.ProtectHome = lib.mkForce false;
> ```
> 
> where `false` could also be `"read-only"` or any other valid choice.

That works. But I think there should be a notice also that you can set it libarieries in your home.
