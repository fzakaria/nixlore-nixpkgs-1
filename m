From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoverdm: init at 0.20
Date: Sun, 18 Feb 2024 16:19:29 +0000
Message-ID: <289757.rc1493799713@nixpkgs.nixlore.dev>
In-Reply-To: <289757.rc1493799485@nixpkgs.nixlore.dev>
References: <289757@nixpkgs.nixlore.dev> <289757.rc1493799485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289757#discussion_r1493799713
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recoverdm/package.nix b/pkgs/by-name/re/recoverdm/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  postInstall = ''
> +    installManPage docs/recoverdm.1
> +  '';
> +
> +  meta = with lib; {
> +    description = "Recover damaged CD DVD and disks with bad sectors";
> +    mainProgram = "recoverdm";
> +    homepage = "https://github.com/D3vil0p3r/recoverdm";

Thank you for this reporting. If the original developer has a repository for it, I can change to it.
