From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcviewer: init at 1.37-unreleased
Date: Sun, 17 Nov 2024 16:06:43 +0000
Message-ID: <276100.rc1845509320@nixpkgs.nixlore.dev>
In-Reply-To: <276100.patch.80a0f81246ae@nixpkgs.nixlore.dev>
References: <276100@nixpkgs.nixlore.dev> <276100.patch.80a0f81246ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276100#discussion_r1845509320
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcviewer/package.nix b/pkgs/by-name/gc/gcviewer/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "1.37-unreleased";
> +  src = fetchFromGitHub {
> +    owner = "chewiebug";
> +    repo = "GCViewer";
> +    rev = "af97692884ac918ccbdf7a123fa698460a1d397e";
> +    hash = "sha256-o4TPerkcu1Um701IHqqRQr/eCjm+WUCbI0uZBlhCBis=";
> +  }
> +;

Please format with the new formatter.
