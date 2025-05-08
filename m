From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gnome48Extensions: init
Date: Thu, 08 May 2025 17:32:50 +0000
Message-ID: <403591.rc2080161501@nixpkgs.nixlore.dev>
In-Reply-To: <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
References: <403591@nixpkgs.nixlore.dev> <403591.patch.b34b339d4e7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403591#discussion_r2080161501
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
> @@ -345,14 +348,63 @@ def find_collisions() -> Dict[PackageName, List[Uuid]]:
> [...]
> +                {
> +                    "bar": [
> +                        "bar_42_to_45@chulsoo.example",
> +                        "bar_44_to_47@younghee.example",
> +                    ],
> +                },
> +                find_collisions(self.extensions, ["45", "46", "47"]),
> +            )

The indentation is off here.
