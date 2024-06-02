From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejson2env: add tests
Date: Sun, 02 Jun 2024 11:49:20 +0000
Message-ID: <316029.rc1623393369@nixpkgs.nixlore.dev>
In-Reply-To: <316029.patch.0c66b01048e2@nixpkgs.nixlore.dev>
References: <316029@nixpkgs.nixlore.dev> <316029.patch.0c66b01048e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316029#discussion_r1623393369
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ejson2env/default.nix b/pkgs/tools/admin/ejson2env/default.nix
> @@ -20,6 +20,10 @@ buildGoModule rec {
>    ];
>  
>    passthru.updateScript = nix-update-script { };
> +  passthru.tests = {

Not blocking, but since we are here...

```suggestion
  passthru = {
    updateScript = nix-update-script { };
    tests = {
```
