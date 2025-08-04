From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nsight_compute: fix
Date: Mon, 04 Aug 2025 20:44:15 +0000
Message-ID: <421728.c3152361075@nixpkgs.nixlore.dev>
In-Reply-To: <421728@nixpkgs.nixlore.dev>
References: <421728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421728#issuecomment-3152361075
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you give https://github.com/NixOS/nixpkgs/pull/430797 a look and see if that fixes the issue? I haven't had the chance to explore the tool or what it does, but if we could use it to profile `saxpy` in the sandbox as a test, that'd be neat. Testing the GUI, however...
