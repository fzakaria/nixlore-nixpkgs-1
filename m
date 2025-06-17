From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: restore local sudo functionality
Date: Tue, 17 Jun 2025 18:19:04 +0000
Message-ID: <416616.rc2152893302@nixpkgs.nixlore.dev>
In-Reply-To: <416616.patch.46cd14bf24d0@nixpkgs.nixlore.dev>
References: <416616@nixpkgs.nixlore.dev> <416616.patch.46cd14bf24d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416616#discussion_r2152893302
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild b/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild
> @@ -35,7 +35,7 @@ _nixos-rebuild() {
>      --profile-name -p # name
>      --rollback
>      --specialisation -c # name
> -    --use-remote-sudo
> +    --use-sudo

Just noticed now, oops: this should be `--sudo`.
