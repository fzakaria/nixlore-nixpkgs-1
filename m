From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Wed, 29 Nov 2023 20:09:08 +0000
Message-ID: <270727.rc1409811957@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1408513479@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1408513479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1409811957
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/build-composefs-dump.py b/nixos/modules/system/etc/build-composefs-dump.py
> @@ -0,0 +1,198 @@
> [...]
> +from typing import Any
> +
> +Attrs = dict[str, Any]
> +
> +
> +class FileType(Enum):
> +    directory = "4"
> +    file = "10"

I've added a link to the man page of composefs-dump which describes the format of the resulting dump. I don't think its super valuable to document the inner workings of this script for now since I expect to have quite a bit of movement here. If you want to understand it, there is no way around reading the script for now.
