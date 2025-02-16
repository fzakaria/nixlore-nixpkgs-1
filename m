From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {envision-unwrapped, envision}: add txkyel as maintainer
Date: Sun, 16 Feb 2025 22:22:50 +0000
Message-ID: <374602.rc1957428557@nixpkgs.nixlore.dev>
In-Reply-To: <374602.rc1949291957@nixpkgs.nixlore.dev>
References: <374602@nixpkgs.nixlore.dev> <374602.rc1949291957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374602#discussion_r1957428557
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -23652,6 +23652,12 @@
>      githubId = 1215104;
>      keys = [ { fingerprint = "B1FD 4E2A 84B2 2379 F4BF  2EF5 FE33 A228 2371 E831"; } ];
>    };
> +  txkyel = {
> +    email = "56144092+txkyel@users.noreply.github.com";

[It's not](https://github.com/NixOS/nixpkgs/blob/e10fa30d76e4fddda8f5b06e39ef90a98853dbb4/maintainers/maintainer-list.nix#L5-L12) and I don't think we want `noreply` emails in the maintainers list
