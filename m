From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] glfw3: general improvements
Date: Sat, 23 Nov 2024 17:58:07 +0000
Message-ID: <358007.c2495560615@nixpkgs.nixlore.dev>
In-Reply-To: <358007@nixpkgs.nixlore.dev>
References: <358007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358007#issuecomment-2495560615
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding my nixpkgs-review result above:

**`x86_64-linux`**
- icesl: wrong src hash, same failure on master
- meshlab: unrelated failure on my builder. I was able to build it successfully
- orca-slicer: actually builds :thinking: 

both darwins:
- gr-framework: fails on master
- openusd: fails on master
- wlay: fails on master
