From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] meshlab{,-unstable}: add darwin support
Date: Sun, 13 Apr 2025 15:22:49 +0000
Message-ID: <396295.c2799995357@nixpkgs.nixlore.dev>
In-Reply-To: <396295@nixpkgs.nixlore.dev>
References: <396295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396295#issuecomment-2799995357
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dwt Thanks for your help — it's never too late and always appreciated!
I'm not very familiar with shared library formats, but I noticed that the plugins also use the .so format in the [official package](https://github.com/cnr-isti-vclab/meshlab/releases/tag/MeshLab-2023.12). Interestingly, when I try to open the plugins from the official package from nix built meshlab, I get the same error.
