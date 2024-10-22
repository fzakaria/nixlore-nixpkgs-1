From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liblsl and python3.pkgs.pylsl: init at 1.16.2
Date: Tue, 22 Oct 2024 12:50:30 +0000
Message-ID: <350286.rc1810665863@nixpkgs.nixlore.dev>
In-Reply-To: <350286.patch.5ba0dd20427a@nixpkgs.nixlore.dev>
References: <350286@nixpkgs.nixlore.dev> <350286.patch.5ba0dd20427a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350286#discussion_r1810665863
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liblsl/package.nix b/pkgs/by-name/li/liblsl/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  cmakeFlags = [ "-DLSL_UNIXFOLDERS=ON" ];
> +
> +  meta = {
> +    description = "C++ lsl library for multi-modal time-synched data transmission over the local network";
> +    homepage = "https://github.com/sccn/liblsl";
> +    changelog = "https://github.com/sccn/liblsl/blob/${src.rev}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

You need to add yourself as a maintainer
