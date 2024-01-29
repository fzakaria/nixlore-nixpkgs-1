From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/regreet: use proper user in tmpfiles
Date: Mon, 29 Jan 2024 12:54:48 +0000
Message-ID: <284722.c1914640435@nixpkgs.nixlore.dev>
In-Reply-To: <284722@nixpkgs.nixlore.dev>
References: <284722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284722#issuecomment-1914640435
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks! with this it seems to get further:

> panicked at /build/regreet-0.1.1-vendor.tar.gz/reln4/src/lib.rs:110:17:
> called `Result::unwrap()` on an `Err` value: BoolError {mesage: Failed to initialize GTK", filename: "/build/regreet-0.1.1-vendor.tar.gz/gtk4/src/rt.rs", function: "gtk4::rt", line: 153 }

i believe this means the PR is an improvement and should be merged, tho i'm not sure if this new issue belongs over here or at the upstream.
if this version works for someone else i'd be curious to copy their setup to narrow down my issue.
