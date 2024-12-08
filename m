From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Sun, 08 Dec 2024 05:43:00 +0000
Message-ID: <362278.rc1874620030@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1874619832@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1874619832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1874620030
X-GitHub-Login: GGG-KILLER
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

I don't see why we wouldn't want it formatted. All other JSON lockfiles in nixpkgs are formatted, so if someone wants this unformatted we wouldn't be the only place to change.

As far as I can tell the current standard is to have them formatted looking at other JSON files in nixpkgs.
