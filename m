From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Linux updates 01-01-2024
Date: Tue, 02 Jan 2024 07:55:27 +0000
Message-ID: <278085.rc1439217656@nixpkgs.nixlore.dev>
In-Reply-To: <278085.rc1439051115@nixpkgs.nixlore.dev>
References: <278085@nixpkgs.nixlore.dev> <278085.rc1439051115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278085#discussion_r1439217656
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
> @@ -1,4 +1,14 @@
>  {
> +    "4.14": {

Fix is in progress: https://github.com/NixOS/nixpkgs/pull/277708
So this is hopefully the last round where we need to watch out for that :)
