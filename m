From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomanagedocker: init at 1.4
Date: Tue, 08 Oct 2024 18:27:42 +0000
Message-ID: <347300.rc1792327238@nixpkgs.nixlore.dev>
In-Reply-To: <347300.rc1792236589@nixpkgs.nixlore.dev>
References: <347300@nixpkgs.nixlore.dev> <347300.rc1792236589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347300#discussion_r1792327238
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomanagedocker/package.nix b/pkgs/by-name/go/gomanagedocker/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  meta = {
> +    description = "TUI tool to manage your docker images, containers and volumes";
> +    homepage = "https://github.com/ajayd-san/gomanagedocker/archive/refs/tags/v1.4.zip";

Fixed it.
