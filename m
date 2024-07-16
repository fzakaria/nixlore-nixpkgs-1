From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsigsegv
Date: Tue, 16 Jul 2024 19:03:56 +0000
Message-ID: <327716.c2231636535@nixpkgs.nixlore.dev>
In-Reply-To: <327716@nixpkgs.nixlore.dev>
References: <327716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327716#issuecomment-2231636535
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After discussion on Matrix we established that this is specific to Rosetta. Ideally we’d pin this job to the one remaining bare‐metal Hydra `x86_64-darwin` builder, but I don’t know if that’s possible. We could also just disable tests for the platform.
