From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.nvm: init at 2.2.16
Date: Mon, 03 Feb 2025 13:31:12 +0000
Message-ID: <379076.rc1939382454@nixpkgs.nixlore.dev>
In-Reply-To: <379076.patch.cd0e425baa24@nixpkgs.nixlore.dev>
References: <379076@nixpkgs.nixlore.dev> <379076.patch.cd0e425baa24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379076#discussion_r1939382454
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/nvm.nix b/pkgs/shells/fish/plugins/nvm.nix
> @@ -0,0 +1,22 @@
> [...]
> +    repo = "nvm.fish";
> +    tag = version;
> +    sha256 = "sha256-GTEkCm+OtxMS3zJI5gnFvvObkrpepq1349/LcEPQRDo=";
> +  };
> +
> +  meta = {
> +    description = "The Node.js version manager you'll adore, crafted just for Fish";
> +    homepage = "https://github.com/jorgebucaran/nvm.fish";

add changelog `https://github.com/jorgebucaran/nvm.fish/releases/tag/${version}/CHANGELOG.md`
