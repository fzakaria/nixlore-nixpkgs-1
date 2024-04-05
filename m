From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-scripts: init at ${linuxHeaders.version}
Date: Fri, 05 Apr 2024 13:25:29 +0000
Message-ID: <301260.rc1553631891@nixpkgs.nixlore.dev>
In-Reply-To: <301260.rc1553611095@nixpkgs.nixlore.dev>
References: <301260@nixpkgs.nixlore.dev> <301260.rc1553611095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301260#discussion_r1553631891
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-scripts/package.nix b/pkgs/by-name/li/linux-scripts/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    xz
> +    bzip2
> +    lzop
> +    lz4
> +    zstd
> +  ];
> +in
> +symlinkJoin {

I'm not sure how nice the code now is. What do you think about the latest version?
