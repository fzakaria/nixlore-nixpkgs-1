From: "aldenparker" <aldenparker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asus-wmi-screenpad-ctl: init at 1.0.0
Date: Fri, 13 Jun 2025 23:39:58 +0000
Message-ID: <416563.rc2146277277@nixpkgs.nixlore.dev>
In-Reply-To: <416563.patch.72b76af1f2be@nixpkgs.nixlore.dev>
References: <416563@nixpkgs.nixlore.dev> <416563.patch.72b76af1f2be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416563#discussion_r2146277277
X-GitHub-Login: aldenparker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asus-wmi-screenpad-ctl/package.nix b/pkgs/by-name/as/asus-wmi-screenpad-ctl/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "asus-wmi-screenpad-ctl";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    repo = "asus-wmi-screenpad-ctl";
> +    owner = "aldenparker";
> +    rev = "v${version}";

Fast! Yes sorry I forgot about this, I will change that
