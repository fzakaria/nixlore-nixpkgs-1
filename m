From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsmasq: remove deprecated option "extraConfig"
Date: Sun, 25 Aug 2024 00:00:57 +0000
Message-ID: <335957.r2259028976@nixpkgs.nixlore.dev>
In-Reply-To: <335957@nixpkgs.nixlore.dev>
References: <335957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335957#pullrequestreview-2259028976
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. But this change needs release notes and a `mkRemovedOptionModule` definition to inform users.
