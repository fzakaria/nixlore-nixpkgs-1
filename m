From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update python uv package
Date: Sun, 24 Nov 2024 16:19:15 +0000
Message-ID: <358751.c2496092778@nixpkgs.nixlore.dev>
In-Reply-To: <358751@nixpkgs.nixlore.dev>
References: <358751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358751#issuecomment-2496092778
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to rebase your commit for this to be merged (Merge PR will not be accepted); Stick to contribution guidelines and rename PR and commit message to something Like: pythonPackages.uv: 0.4.30 -> 0.5.4
Also you need to update the hash of the src (version changed)
