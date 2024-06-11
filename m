From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: julia.withPackages with Plots
Date: Tue, 11 Jun 2024 22:04:36 +0000
Message-ID: <319149.c2161676855@nixpkgs.nixlore.dev>
In-Reply-To: <319149@nixpkgs.nixlore.dev>
References: <319149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319149#issuecomment-2161676855
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, there are some problems with Julia 1.10 I've been meaning to investigate.

In the meantime 1.9 should work: `nix-shell -p 'julia_19.withPackages ["Plots"]'`
