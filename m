From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librewolf: 135.0-1 -> 135.0.1-1
Date: Mon, 03 Mar 2025 00:19:40 +0000
Message-ID: <386426.rc1976758022@nixpkgs.nixlore.dev>
In-Reply-To: <386426.rc1976675991@nixpkgs.nixlore.dev>
References: <386426@nixpkgs.nixlore.dev> <386426.rc1976675991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386426#discussion_r1976758022
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/librewolf/src.json b/pkgs/applications/networking/browsers/librewolf/src.json
> @@ -1,11 +1,13 @@
> [...]
> -  "packageVersion": "135.0-1",
> +  "packageVersion": "135.0.1-1",
>    "source": {
> -    "rev": "135.0-1",
> -    "hash": "sha256-UyKfgu6/VAfPkLCjlGgG8SGAG/nOyoP3uyesXqLc5Dk"
> +    "rev": "135.0.1-1",
> +    "hash": "sha256-UyKfgu6/VAfPkLCjlGgG8SGAG/nOyoP3uyesXqLc5Dk",
> +    "sha256": "19w4734qbzhrsdhbzz9m82s7fhz1wndv0rkkbz6xjxwad94dgzy3"

Nice catch. I just ran the update script, and this probably explains why it is not updated automatically.

My computer is not around so I won't be able to change it in the next few hours. Feel free to open another PR instead of this.
