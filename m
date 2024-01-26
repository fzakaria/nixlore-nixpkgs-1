From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.aocd
Date: Fri, 26 Jan 2024 16:03:26 +0000
Message-ID: <283807.c1912303413@nixpkgs.nixlore.dev>
In-Reply-To: <283807@nixpkgs.nixlore.dev>
References: <283807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283807#issuecomment-1912303413
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the looks of things, the latest package has a new dependency on aocd-example-parser (it was split into a separate repository). That needs to be packaged into nixpkgs and added as a dependency to aocd.
