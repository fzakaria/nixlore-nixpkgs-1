From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.betterproto: disable failing pydantic tests
Date: Sat, 20 Jan 2024 11:35:50 +0000
Message-ID: <281994.rc1460389424@nixpkgs.nixlore.dev>
In-Reply-To: <281994.rc1458948418@nixpkgs.nixlore.dev>
References: <281994@nixpkgs.nixlore.dev> <281994.rc1458948418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281994#discussion_r1460389424
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/betterproto/default.nix b/pkgs/development/python-modules/betterproto/default.nix
> @@ -63,13 +70,14 @@ buildPythonPackage rec {
>    '';
>  
>    meta = with lib; {
> -    description = "Clean, modern, Python 3.6+ code generator & library for Protobuf 3 and async gRPC";
> +    description = "Code generator & library for Protobuf 3 and async gRPC";

The "marketing part" or "how upstream thinks the project looks like" usually doesn't really add a lot of value to the description. If the library is modern and clean then we would not need to disable tests :wink: 

Sure, this change is highly opinionated.
