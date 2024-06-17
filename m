From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: split out the Darwin build into a separate expression
Date: Mon, 17 Jun 2024 18:11:13 +0000
Message-ID: <319047.c2174025815@nixpkgs.nixlore.dev>
In-Reply-To: <319047@nixpkgs.nixlore.dev>
References: <319047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319047#issuecomment-2174025815
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `x86_64-darwin`, I went through each of these derivations and tried to build them directly. The only one that failed to build also failed to build on master: `nix-build -A python3Packages.pyopencl`.

I did not try to build on x86_64-linux yet.
