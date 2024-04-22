From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: use fixpoint instead of rec
Date: Mon, 22 Apr 2024 01:16:54 +0000
Message-ID: <305867.c2068314609@nixpkgs.nixlore.dev>
In-Reply-To: <305867@nixpkgs.nixlore.dev>
References: <305867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305867#issuecomment-2068314609
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably should make sure that it at least doesn't cause any rebuilds.

The eval check should label the issue with the number of rebuilds, but I’m not expecting any.
