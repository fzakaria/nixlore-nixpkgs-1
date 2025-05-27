From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 27 May 2025 06:43:05 +0000
Message-ID: <388463.rc2108317116@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2107924763@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2107924763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2108317116
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -273,7 +381,6 @@ let
>  in
>  {
>    imports = [
> -    (mkRemovedOptionModule [ "services" "dovecot2" "package" ] "")

I added that option back - we're adding 2.4 and keeping 2.3 around, so users need a way to specify which version they want to use
