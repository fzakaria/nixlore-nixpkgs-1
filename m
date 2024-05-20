From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clight-gui: init at 0-unstable-2023-02-21
Date: Mon, 20 May 2024 09:10:42 +0000
Message-ID: <299208.rc1606484355@nixpkgs.nixlore.dev>
In-Reply-To: <299208.rc1606196493@nixpkgs.nixlore.dev>
References: <299208@nixpkgs.nixlore.dev> <299208.rc1606196493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299208#discussion_r1606484355
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clight-gui/package.nix b/pkgs/by-name/cl/clight-gui/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libsForQt5.qtbase
> +    libsForQt5.qtcharts
> +  ];
> +
> +  meta = with lib; {

Changed, but I'm not sure I understand the problem. Could you give me an example of problematic behavior or point me to a relevant issue/pr/discussion?
