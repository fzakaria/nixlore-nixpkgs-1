From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd: add sysupdated
Date: Tue, 15 Jul 2025 16:10:17 +0000
Message-ID: <424101.rc2207940571@nixpkgs.nixlore.dev>
In-Reply-To: <424101.rc2202880231@nixpkgs.nixlore.dev>
References: <424101@nixpkgs.nixlore.dev> <424101.rc2202880231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424101#discussion_r2207940571
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-sysupdate.nix b/nixos/tests/systemd-sysupdate.nix
> @@ -62,7 +62,8 @@ in
>    testScript = ''
>      server.wait_for_unit("nginx.service")
>  
> -    target.succeed("systemctl start systemd-sysupdate")

Thanks, good catch! This is fixed now
