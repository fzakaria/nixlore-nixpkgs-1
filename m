From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: Tries to stop transient mount units
Date: Mon, 23 Sep 2024 19:40:04 +0000
Message-ID: <343975.c2369208968@nixpkgs.nixlore.dev>
In-Reply-To: <343975@nixpkgs.nixlore.dev>
References: <343975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343975#issuecomment-2369208968
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see `Failed unmounting /nix/store.` with perl stc as well. I wonder if the difference isn't what they're doing; but rather that ng is exiting with a fail code where perl wouldn't.
