From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault, vault-bin: 1.15.5 -> 1.15.6
Date: Fri, 22 Mar 2024 22:17:10 +0000
Message-ID: <292848.c2016012270@nixpkgs.nixlore.dev>
In-Reply-To: <292848@nixpkgs.nixlore.dev>
References: <292848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292848#issuecomment-2016012270
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure this is happening due to `buildGoModule` being updated to Go 1.22. it seems to change the vendor hashes in some cases.
