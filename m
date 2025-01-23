From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Thu, 23 Jan 2025 13:58:15 +0000
Message-ID: <357523.r2569940853@nixpkgs.nixlore.dev>
In-Reply-To: <357523@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#pullrequestreview-2569940853
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`systemd-repart` can already do this. And there are a number of reasons we should just stick to that rather than adding another module for the same thing. `systemd-repart` is safer and more robust. We already have the modules for `systemd-repart`. And `systemd-repart` represents very little maintenance burden on us since upstream maintains it. Of course I'm also always wary of adding bespoke bash scripts for critical bootup tasks as well. EDIT: Oh and we have NixOS tests for `systemd-repart`.
