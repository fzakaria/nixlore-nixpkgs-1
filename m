From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Arcan updates
Date: Fri, 28 Jun 2024 15:27:10 +0000
Message-ID: <310831.c2197178043@nixpkgs.nixlore.dev>
In-Reply-To: <310831@nixpkgs.nixlore.dev>
References: <310831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310831#issuecomment-2197178043
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps make the `sources` import a default in the `callPackage` args which thus in turn can leverage the `.override` interface? Then `arcan.override (old: { sources = old.sources // { tracy = old.sources.letoram-tracy; })` becomes possible
