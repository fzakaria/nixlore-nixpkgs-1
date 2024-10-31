From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyeda2kicad: init at 0.8.0
Date: Thu, 31 Oct 2024 08:06:37 +0000
Message-ID: <349429.rc1824041209@nixpkgs.nixlore.dev>
In-Reply-To: <349429.patch.87da7424c4ba@nixpkgs.nixlore.dev>
References: <349429@nixpkgs.nixlore.dev> <349429.patch.87da7424c4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349429#discussion_r1824041209
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -941,11 +941,7 @@
> [...]
>      matrix = "@albertodvp:matrix.org";
>      name = "Alberto Fanton";
> -    keys = [
> -      {
> -        fingerprint = "63FD 3A4F 4832 946C B808  8E3C C852 4052 69E7 A087";
> -      }
> -    ];
> +    keys = [ { fingerprint = "63FD 3A4F 4832 946C B808  8E3C C852 4052 69E7 A087"; } ];

Please undo these unrelated formatting changes.
