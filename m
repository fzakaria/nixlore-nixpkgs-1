From: "ngaro" <ngaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix #131353 Don't wrap byobu-launch
Date: Tue, 23 Dec 2025 22:46:09 +0000
Message-ID: <279950.c3688152457@nixpkgs.nixlore.dev>
In-Reply-To: <279950@nixpkgs.nixlore.dev>
References: <279950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279950#issuecomment-3688152457
X-GitHub-Login: ngaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason why this PR is not yet merged is because your commit tries to change `pkgs/tools/misc/byobu/default.nix` but the file seems to have moved to `pkgs/by-name/by/byobu/package.nix`. Hopefully it will be merged when you change this
