From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mpc: 0.34 -> 0.35
Date: Thu, 17 Oct 2024 15:30:01 +0000
Message-ID: <347387.c2419867465@nixpkgs.nixlore.dev>
In-Reply-To: <347387@nixpkgs.nixlore.dev>
References: <347387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347387#issuecomment-2419867465
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO "green aliases" make sense when you have different established spellings (i.e. `network-manager` and `NetworkManager`) or versioned dependencies (i.e. `glfw` and `glfw3`).

I personally never understood why it was called `mpc-cli` before, as every other distro I know of calls it `mpc`. I think we should discourage the use of other package names, as `mpc` seems to be the established standard.
