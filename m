From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgui: 1.90.6 -> 1.91.4
Date: Sun, 20 Oct 2024 00:42:36 +0000
Message-ID: <349885.rc1807542332@nixpkgs.nixlore.dev>
In-Reply-To: <349885.patch.2676fb552f43@nixpkgs.nixlore.dev>
References: <349885@nixpkgs.nixlore.dev> <349885.patch.2676fb552f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349885#discussion_r1807542332
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imgui/default.nix b/pkgs/development/libraries/imgui/default.nix
> @@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
>      owner = "ocornut";
>      repo = "imgui";
>      rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
If we're in here doing a manual update.
