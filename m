From: "evris99" <evris99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] timew-sync-client: init at 1.0.1-unstable-2024-08-05
Date: Mon, 15 Jul 2024 17:47:20 +0000
Message-ID: <326945.rc1678192231@nixpkgs.nixlore.dev>
In-Reply-To: <326945.rc1677117845@nixpkgs.nixlore.dev>
References: <326945@nixpkgs.nixlore.dev> <326945.rc1677117845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326945#discussion_r1678192231
X-GitHub-Login: evris99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/timew-sync-client/default.nix b/pkgs/applications/misc/timew-sync-client/default.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, fetchFromGitHub
> +, python3Packages
> +}:
> +
> +python3Packages.buildPythonApplication {
> +  pname = "timew-sync-client";
> +  version = "1.0.1";

Done
