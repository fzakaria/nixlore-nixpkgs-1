From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Sun, 08 Dec 2024 08:25:41 +0000
Message-ID: <362278.rc1874706973@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1874619832@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1874619832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1874706973
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/openutau/deps.json b/pkgs/applications/audio/openutau/deps.json
> @@ -0,0 +1,1207 @@
> +[
> +  {
> +    "pname": "AsyncIO",
> +    "version": "0.1.69",
> +    "hash": "sha256-JQKq/U71NQTfPuUqj7z5bALe+d7G1o3GcI8kvVDxy6o="
> +  },

This has no impact on entropy which is the only thing we care about w.r.t. git.
