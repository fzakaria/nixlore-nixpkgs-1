From: "diadatp" <diadatp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pantum-driver
Date: Sun, 16 Jun 2024 21:45:37 +0000
Message-ID: <319347.c2171898479@nixpkgs.nixlore.dev>
In-Reply-To: <319347@nixpkgs.nixlore.dev>
References: <319347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319347#issuecomment-2171898479
X-GitHub-Login: diadatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a way to add the browser downloaded file to the nix store such that it is picked up during the build from the store instead of downloaded? `nix-prefetch-url --unpack` from a local HTTP server does not seem to work.
