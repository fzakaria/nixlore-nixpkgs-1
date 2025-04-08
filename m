From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/image/amazon: introduce
Date: Tue, 08 Apr 2025 08:25:02 +0000
Message-ID: <346940.rc2032669594@nixpkgs.nixlore.dev>
In-Reply-To: <346940.rc2032629117@nixpkgs.nixlore.dev>
References: <346940@nixpkgs.nixlore.dev> <346940.rc2032629117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346940#discussion_r2032669594
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -315,7 +315,7 @@ rec {
>          modules = [
>            configuration
>            versionModule
> -          ./maintainers/scripts/ec2/amazon-image.nix

Amazon image zfs hasn't been uploaded in 3 years. I see no need to keep it around. Only users are people building and uploading them themselves.  I can add a release note that zfs will be removed.
