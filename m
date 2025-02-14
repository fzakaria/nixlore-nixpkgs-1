From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwerty-fr: fix xbd support.
Date: Fri, 14 Feb 2025 14:46:13 +0000
Message-ID: <381998.c2659518932@nixpkgs.nixlore.dev>
In-Reply-To: <381998@nixpkgs.nixlore.dev>
References: <381998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381998#issuecomment-2659518932
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No you can leave it open, with the following notes:

* Ideally upstream adopts those files after you make a PR to them.
* Until a new version is released which contains those files & the package is updated to that version, you can use `fetchpatch` to add the files to the sources
* Packaging the XML files _does_ resolve an issue, so that should be done.
