From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Mon, 17 Jun 2024 17:17:19 +0000
Message-ID: <320189.c2173933646@nixpkgs.nixlore.dev>
In-Reply-To: <320189@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#issuecomment-2173933646
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the use of an overlay, odd formatting and unexplained `shell.nix` ? would like justification/explanation.

The formatting is the result of `nixfmt` shell.nix should have been omitted. The reason for overlay is because I needed to pull two dependencies which have not been packaged but I realize now this is not necessary and there is an alternative method.
