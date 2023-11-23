From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.fileset`: Implicitly coerce lists to unions
Date: Thu, 23 Nov 2023 21:27:30 +0000
Message-ID: <267387.c1824925178@nixpkgs.nixlore.dev>
In-Reply-To: <267387@nixpkgs.nixlore.dev>
References: <267387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267387#issuecomment-1824925178
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh and if we have this, we probably don't need [`lib.fileset.empty`](https://github.com/NixOS/nixpkgs/issues/266366) then, because `[ ]` is empty!
