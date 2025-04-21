From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp3: add meta.changelog, modernize
Date: Mon, 21 Apr 2025 20:44:32 +0000
Message-ID: <400618.rc2052975702@nixpkgs.nixlore.dev>
In-Reply-To: <400618@nixpkgs.nixlore.dev>
References: <400618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400618#discussion_r2052975702
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp3/default.nix b/pkgs/development/libraries/nghttp3/default.nix
> @@ -42,9 +42,10 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {

```suggestion
  meta = {
```
