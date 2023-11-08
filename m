From: "dmytrokyrychuk" <dmytrokyrychuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-agent: add dependencies for its extensions
Date: Wed, 08 Nov 2023 19:26:06 +0000
Message-ID: <266310.c1802513544@nixpkgs.nixlore.dev>
In-Reply-To: <266310@nixpkgs.nixlore.dev>
References: <266310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266310#issuecomment-1802513544
X-GitHub-Login: dmytrokyrychuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

waagent has a list of runtime dependencies [here](https://github.com/NixOS/nixpkgs/blob/c4086e5ce97e877be645812e614add3005455a4c/pkgs/applications/networking/cluster/waagent/default.nix#L34). Is there a difference between adding extra dependencies to that list and to the service path like in this PR?
