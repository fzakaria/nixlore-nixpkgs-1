From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panopticon: remove
Date: Sat, 25 Jan 2025 10:29:46 +0000
Message-ID: <376636.rc1929519243@nixpkgs.nixlore.dev>
In-Reply-To: <376636.patch.ca27b6276c60@nixpkgs.nixlore.dev>
References: <376636@nixpkgs.nixlore.dev> <376636.patch.ca27b6276c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376636#discussion_r1929519243
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1047,6 +1047,7 @@ mapAliases {
>    PageEdit = pageedit; # Added 2024-01-21
>    p2pvc = throw "p2pvc has been removed as it is unmaintained upstream and depends on OpenCV 2"; # Added 2024-08-20
>    packet-cli = throw "'packet-cli' has been renamed to/replaced by 'metal-cli'"; # Converted to throw 2024-10-17
> +  panopticon = throw "'panopticon' has been removed because it unmaintained upstream"; # Added 2025-01-25

```suggestion
  panopticon = throw "'panopticon' has been removed because it is unmaintained upstream"; # Added 2025-01-25
```
