From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspellDicts add fa-IR (Persian)
Date: Tue, 07 Nov 2023 15:46:59 +0000
Message-ID: <264409.c1798963310@nixpkgs.nixlore.dev>
In-Reply-To: <264409@nixpkgs.nixlore.dev>
References: <264409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264409#issuecomment-1798963310
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think the [commit message](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) needs to be rewritten to `hunspellDicts.fa-ir: init at 3.3` or `hunspellDicts.fa-ir: init at experimental 3.4` otherwise ofborg does not understand it.

@ofborg build hunspellDicts.fa-ir
