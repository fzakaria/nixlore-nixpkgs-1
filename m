From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs_{18,20}: fix build with LLVM 19
Date: Tue, 19 Nov 2024 23:54:01 +0000
Message-ID: <356408.c2487003146@nixpkgs.nixlore.dev>
In-Reply-To: <356408@nixpkgs.nixlore.dev>
References: <356408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356408#issuecomment-2487003146
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why it's the case, it could be that the vendored one is still compiled without being included in the binary, and I'm not familiar enough with the build tooling to help.
