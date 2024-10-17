From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 2.0.18 -> 2.0.20
Date: Thu, 17 Oct 2024 09:11:14 +0000
Message-ID: <349233.rc1804403761@nixpkgs.nixlore.dev>
In-Reply-To: <349233.patch.bff96234a226@nixpkgs.nixlore.dev>
References: <349233@nixpkgs.nixlore.dev> <349233.patch.bff96234a226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349233#discussion_r1804403761
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/mosquitto/default.nix b/pkgs/servers/mqtt/mosquitto/default.nix
> @@ -86,6 +86,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {

missing meta.mainProgram

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
