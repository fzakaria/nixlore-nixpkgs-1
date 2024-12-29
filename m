From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuist: init at 4.38.2
Date: Sun, 29 Dec 2024 23:05:34 +0000
Message-ID: <369050.rc1899206082@nixpkgs.nixlore.dev>
In-Reply-To: <369050.patch.1f5284873306@nixpkgs.nixlore.dev>
References: <369050@nixpkgs.nixlore.dev> <369050.patch.1f5284873306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369050#discussion_r1899206082
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuist/package.nix b/pkgs/by-name/tu/tuist/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Command line tool that leverages project generation to abstract intricacies of Xcode projects";

I realise this is taken direct from their page, but it reads a lot like marketing copy and it isn't very clear what it means. Is there a better short description around?
