From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.11: gcc12 always first in PATH when `nix-shell -p gcc11` or `nix-shell -p gcc13`
Date: Tue, 23 Jan 2024 16:15:54 +0000
Message-ID: <283248.c1906408540@nixpkgs.nixlore.dev>
In-Reply-To: <283248@nixpkgs.nixlore.dev>
References: <283248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283248#issuecomment-1906408540
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevertheless, something must have changed in the past weeks that changes the order of the PATH entries. I and another person could verify on different systems that it worked 2 weeks ago and gcc13 was used indeed. 🤔 

I'm 99% sure that something changed upstream. Very weird.
