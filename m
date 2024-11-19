From: "weitzj" <weitzj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steampipe: 0.24.2 -> 1.0.0
Date: Tue, 19 Nov 2024 09:28:11 +0000
Message-ID: <357207.rc1847975217@nixpkgs.nixlore.dev>
In-Reply-To: <357207.patch.69e0b18a2c62@nixpkgs.nixlore.dev>
References: <357207@nixpkgs.nixlore.dev> <357207.patch.69e0b18a2c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357207#discussion_r1847975217
X-GitHub-Login: weitzj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steampipe/package.nix b/pkgs/by-name/st/steampipe/package.nix
> @@ -47,8 +49,6 @@ buildGoModule rec {
>        skippedTests = [
>          # panic: could not create backups directory: mkdir /var/empty/.steampipe: operation not permitted
>          "TestTrimBackups"
> -        # Skip tests that require network access

This test does not exist any more.
