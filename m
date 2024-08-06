From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] material-maker: init at 1.3
Date: Tue, 06 Aug 2024 09:55:30 +0000
Message-ID: <331491.c2270875613@nixpkgs.nixlore.dev>
In-Reply-To: <331491@nixpkgs.nixlore.dev>
References: <331491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331491#issuecomment-2270875613
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This issue](https://github.com/NixOS/nixpkgs/issues/315337) is the only thing I can find about `let in` vs `finalAttrs`.
It appears to be debated, but `finalAttrs` has the advantage to allow easy overrides.

You could indeed drop the use of `let in` and move everything inside `mkDerivation` using `finalAttrs` (imho it would be better), but I am by no means an expert on this.

If you choose to keep the `let in` as is, I think you can remove `finalAttrs`.
