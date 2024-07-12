From: "scaxyz" <scaxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: fix timeline options type
Date: Fri, 12 Jul 2024 13:24:28 +0000
Message-ID: <324083.c2225586049@nixpkgs.nixlore.dev>
In-Reply-To: <324083@nixpkgs.nixlore.dev>
References: <324083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324083#issuecomment-2225586049
X-GitHub-Login: scaxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



I think all TIMELINE_LIMIT_* options should be type string or int, since the snapper documentation says they are number or range.

    TIMELINE_LIMIT_HOURLY=number or range

https://man.archlinux.org/man/snapper-configs.5#VARIABLES

    range
    A range of numbers given as min-value-max-value, e.g. "10-20".

https://man.archlinux.org/man/snapper-configs.5#TYPES
