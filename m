From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Tue, 12 Mar 2024 20:14:52 +0000
Message-ID: <284010.c1992502075@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-1992502075
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage As a side note, how are you generating the lockfile hashes for the derivation?

I'm using [nix-update](https://github.com/Mic92/nix-update) for this. Doing this manually would be quite annoying.
For this specific package, I specify the version that I want:
```sh
nix-update zed-editor --version 0.125.4
```
because the git repo has several "pre-releases" which could be selected.
