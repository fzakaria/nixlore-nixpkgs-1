From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glance: init at 0.3.0
Date: Sun, 12 May 2024 12:25:59 +0000
Message-ID: <310955.rc1597627428@nixpkgs.nixlore.dev>
In-Reply-To: <310955.rc1597627023@nixpkgs.nixlore.dev>
References: <310955@nixpkgs.nixlore.dev> <310955.rc1597627023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310955#discussion_r1597627428
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5508,6 +5508,12 @@
>        fingerprint = "9484 44FC E03B 05BA 5AB0  591E C37B 1C1D 44C7 86EE";
>      }];
>    };
> +  dvn = {

Okay, I'll change it, though I don't really like that. It's not clear this is preferred in the linked documentation on adding maintainers, for the record. I know because I checked before making this commit.
