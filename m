From: "rafaelsgirao" <rafaelsgirao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unFTP: init at 0.14.5
Date: Thu, 18 Jan 2024 12:21:36 +0000
Message-ID: <281588.rc1457365402@nixpkgs.nixlore.dev>
In-Reply-To: <281588.rc1456420341@nixpkgs.nixlore.dev>
References: <281588@nixpkgs.nixlore.dev> <281588.rc1456420341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281588#discussion_r1457365402
X-GitHub-Login: rafaelsgirao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/unftp/default.nix b/pkgs/servers/unftp/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "unFTP";
> +  version = "0.14.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "bolcom";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-CPq4CH7reS5AI145l8U1nekm2MKnmoBfVqENR9QOKF4";

Why is `hash` preferred over `sha256`? I used to use `hash`, but thought being explicit on the hash type was better.
