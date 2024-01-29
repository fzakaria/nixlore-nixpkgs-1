From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openapi-generator-cli: set mainProgram and use finalAttrs
Date: Mon, 29 Jan 2024 07:16:39 +0000
Message-ID: <284102.rc1469160964@nixpkgs.nixlore.dev>
In-Reply-To: <284102.patch.11accf5936a2@nixpkgs.nixlore.dev>
References: <284102@nixpkgs.nixlore.dev> <284102.patch.11accf5936a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284102#discussion_r1469160964
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openapi-generator-cli/default.nix b/pkgs/tools/networking/openapi-generator-cli/default.nix
> @@ -35,10 +35,11 @@ let this = stdenv.mkDerivation rec {
>      sourceProvenance = with sourceTypes; [ binaryBytecode ];

I think you might've missed one in `changelog`
