From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyobjc-core: init at 10.3.1
Date: Wed, 27 Nov 2024 01:43:42 +0000
Message-ID: <358063.c2502461121@nixpkgs.nixlore.dev>
In-Reply-To: <358063@nixpkgs.nixlore.dev>
References: <358063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358063#issuecomment-2502461121
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same error for me: `system: "aarch64-darwin", multi-user?: yes, version: nix-env (Nix) 2.23.4, channels(root): "nixpkgs", nixpkgs: /nix/store/idq1bmwwy9rlkc21hccvx42wlwpxsx1f-source`

Nuts. Can you post the logfile as a gist? (I've tried looking for tests involving that selector and I can't find them in the sources, and I haven't been able to reproduce your error. I'm hoping the log gives a clue.)
