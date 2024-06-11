From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] streamdeck-ui: 3.1.0 -> 4.1.2
Date: Tue, 11 Jun 2024 13:01:45 +0000
Message-ID: <318899.rc1634848854@nixpkgs.nixlore.dev>
In-Reply-To: <318899.patch.0377e02b2896@nixpkgs.nixlore.dev>
References: <318899@nixpkgs.nixlore.dev> <318899.patch.0377e02b2896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318899#discussion_r1634848854
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/streamdeck-ui/update-pillow.patch b/pkgs/applications/misc/streamdeck-ui/update-pillow.patch
> @@ -1,13 +1,13 @@
> [...]
> - streamdeck = "^0.9.3"
> --pillow = "^9.4.0"
> -+pillow = "^10.0.0"
> - pynput = "^1.7.6"
> + python = ">=3.8,<3.13"
> + streamdeck = "^0.9.5"
> +-pillow = "10.2.0"
> ++pillow = "^10.2.0"

This patch is going to conflict continuously. Consider:
https://nixos.org/manual/nixpkgs/stable/#using-pythonrelaxdepshook
