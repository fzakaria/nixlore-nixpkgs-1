From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Wed, 29 Nov 2023 08:31:52 +0000
Message-ID: <270727.rc1408923611@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1408912284@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1408912284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1408923611
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/build-composefs-dump.py b/nixos/modules/system/etc/build-composefs-dump.py
> @@ -0,0 +1,198 @@
> [...]
> +        return " ".join(line_list)
> +
> +
> +def eprint(s: Any) -> None:
> +    print(s, file=sys.stderr)
> +
> +
> +def leading_directories(path: str) -> list[str]:

Ok. Maybe not quite the same but I think pathlib could make things more clearer and requires less doc comments to understand the code.
