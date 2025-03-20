From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: enable HTTP/3 via QUIC
Date: Thu, 20 Mar 2025 18:40:29 +0000
Message-ID: <388953.rc2006241400@nixpkgs.nixlore.dev>
In-Reply-To: <388953.rc2001498124@nixpkgs.nixlore.dev>
References: <388953@nixpkgs.nixlore.dev> <388953.rc2001498124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388953#discussion_r2006241400
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-servers/h2o/basic.nix b/nixos/tests/web-servers/h2o/basic.nix
> @@ -102,6 +109,9 @@ import ../../make-test-python.nix (
>                HTTP
>                TLS
>              ];
> +            firewall.allowedUDPPorts = with port; [
> +              TLS

@SuperSandro2000 I know you like to leave drive-by comments on PRs, but you should really follow up if you are going to do so. …Otherwise other folks will think you are actively reviewing it—but instead contributors/maintainers get hanging questions that prevent getting features merged.
