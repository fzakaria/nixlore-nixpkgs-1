From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] GNOME updates 2024-06-25
Date: Tue, 25 Jun 2024 14:10:17 +0000
Message-ID: <322324.c2189071237@nixpkgs.nixlore.dev>
In-Reply-To: <322324@nixpkgs.nixlore.dev>
References: <322324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322324#issuecomment-2189071237
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release notes mentioned 1.46.2 but I am not sure if it was not a typo.
Would need to double check that the relevant commit is included.

On Tue, 25 Jun 2024, 15:27 Masum Reza, ***@***.***> wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/tools/networking/networkmanager/openvpn/default.nix
> <https://github.com/NixOS/nixpkgs/pull/322324#discussion_r1652824342>:
>
> > @@ -21,11 +21,11 @@
>
>  stdenv.mkDerivation rec {
>    pname = "NetworkManager-openvpn";
> -  version = "1.10.2";
>
> Does NM 1.46.2 supports networkmanager-openvpn 1.12.0?
>
> We can do a partial backport of this to stable then.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/322324#discussion_r1652824342>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY7IWGWHTYSSW3IPMKDZJFV2XAVCNFSM6AAAAABJ3BEL2OVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZDCMZYGY4DAMJUG4>
> .
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
