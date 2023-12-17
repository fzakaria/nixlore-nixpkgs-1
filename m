From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad-realthunder: init at 2023.01.31
Date: Sun, 17 Dec 2023 22:38:25 +0000
Message-ID: <273555.rc1429294884@nixpkgs.nixlore.dev>
In-Reply-To: <273555.patch.b9ea164053ef@nixpkgs.nixlore.dev>
References: <273555@nixpkgs.nixlore.dev> <273555.patch.b9ea164053ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273555#discussion_r1429294884
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/realthunder.nix b/pkgs/applications/graphics/freecad/realthunder.nix
> @@ -0,0 +1,8 @@
> +import ./generic.nix rec {

Instead of a loose name like  "generic", I suggest 
```suggestion
import ./make-freecad.nix rec {
```

On the other hand, I truly prefer the `override*` framework.
