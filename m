From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] nixos/dhcpcd: harden and run as unprivileged user
Date: Tue, 26 Dec 2023 20:35:06 +0000
Message-ID: <276919.c1869760496@nixpkgs.nixlore.dev>
In-Reply-To: <276919@nixpkgs.nixlore.dev>
References: <276919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276919#issuecomment-1869760496
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you consider/try with DynamicUser?

No, but I think it should work alright: there isn't too much state being handled (just a couple of files per interface + one for each wireless network) and no other user in the dhcpcd group.
