From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-mirror: init at 0.5.4
Date: Tue, 02 Jan 2024 10:50:02 +0000
Message-ID: <278162.rc1439337365@nixpkgs.nixlore.dev>
In-Reply-To: <278162.rc1439305850@nixpkgs.nixlore.dev>
References: <278162@nixpkgs.nixlore.dev> <278162.rc1439305850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278162#discussion_r1439337365
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apt-mirror/package.nix b/pkgs/by-name/ap/apt-mirror/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool that provides the ability to mirror any parts of apt sources";
> +    homepage = "https://github.com/apt-mirror/apt-mirror";
> +    changelog = "https://github.com/apt-mirror/apt-mirror/blob/${src.rev}/CHANGELOG";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ ];

as I wrote that I thought the same thing,
but surely the intention that it must be set to something that is not `empty list` or `null`

if thats indeed the case, we should update the README.md
