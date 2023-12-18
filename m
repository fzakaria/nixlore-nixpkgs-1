From: "br337" <br337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nlohmann_json_schema_validator: init at 2.3.0
Date: Mon, 18 Dec 2023 21:04:18 +0000
Message-ID: <275224.rc1430644040@nixpkgs.nixlore.dev>
In-Reply-To: <275224.rc1430628847@nixpkgs.nixlore.dev>
References: <275224@nixpkgs.nixlore.dev> <275224.rc1430628847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275224#discussion_r1430644040
X-GitHub-Login: br337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2615,6 +2615,12 @@
>        fingerprint = "F549 3B7F 9372 5578 FDD3  D0B8 A1BC 8428 323E CFE8";
>      }];
>    };
> +  br337 = {
> +    name = "Brian Porumb";

Sure thing.

But keep in mind that the top comment in `maintainers-list.nix` isn't sorted in the correct order either. https://github.com/NixOS/nixpkgs/blob/4bfea513e208c4175fae8b59c0f94233b508c958/maintainers/maintainer-list.nix#L3-L16

The ordering should also be correct now
