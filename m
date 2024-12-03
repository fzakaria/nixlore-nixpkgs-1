From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove unused {lib,}clang from more build closures
Date: Tue, 03 Dec 2024 18:15:45 +0000
Message-ID: <361298.c2515272678@nixpkgs.nixlore.dev>
In-Reply-To: <361298@nixpkgs.nixlore.dev>
References: <361298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361298#issuecomment-2515272678
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested successfully zed-editor on aarch64-darwin. Would be curious to know what failure @GaetanLepage is experiencing.

Maybe the builder just didn't like building 10 rust packages on 8 lonely cores...
