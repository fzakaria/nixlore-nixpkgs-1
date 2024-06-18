From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.jaxlibWithCuda`
Date: Tue, 18 Jun 2024 14:51:47 +0000
Message-ID: <296737.c2176303085@nixpkgs.nixlore.dev>
In-Reply-To: <296737@nixpkgs.nixlore.dev>
References: <296737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296737#issuecomment-2176303085
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://github.com/NixOS/nixpkgs/assets/33826198/f2a22f9f-18e1-484f-96a4-a67305597e4e)
These are the hashes I get after running `nix-build -A python3Packages.jaxlibWithCuda` on the current master (3734012f61bc3bed38fc2f17e84df1e98b37e218).

I am puzzled by the fact that this exact commands builds fine for @GaetanLepage . My expectation would have been that the behaviour should be the same if we are on the same platform (I am on x86_64-linux).

Do you have an idea how we can dig deeper into this?
