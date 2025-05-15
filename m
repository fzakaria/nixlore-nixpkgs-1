From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.omemo: init at 1.2.0, python3Packages.twomemo: init at 1.1.0, python3Packages.oldmemo: init at 1.1.0
Date: Thu, 15 May 2025 20:29:29 +0000
Message-ID: <407423.rc2091914005@nixpkgs.nixlore.dev>
In-Reply-To: <407423.rc2091865542@nixpkgs.nixlore.dev>
References: <407423@nixpkgs.nixlore.dev> <407423.rc2091865542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407423#discussion_r2091914005
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omemo/default.nix b/pkgs/development/python-modules/omemo/default.nix

there's a missing module `oldmemo` required by tests. Do you suggest adding the CheckHook and turning off the tests until the module is packaged or leave it out altogether (for now)?
