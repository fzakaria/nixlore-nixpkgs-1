From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx-greemdev: init at 1.2.76
Date: Fri, 22 Nov 2024 10:54:32 +0000
Message-ID: <353897.c2493474188@nixpkgs.nixlore.dev>
In-Reply-To: <353897@nixpkgs.nixlore.dev>
References: <353897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353897#issuecomment-2493474188
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. ah true. One thing we could do is add `nixfmt-rfc-style` to the update script and run `nixfmt` on the deps file after its generated but that does also increase the length significantly from 256 to 1261!  
  Ignore would be nice but doesn't seem to exist: https://github.com/NixOS/nixfmt/issues/91  
  ironically `nixfmt-rfc-style` when it updates will also have this problem when it updates as it needs some generated files: https://github.com/NixOS/nixpkgs/pull/336322/files
  cc: @NixOS/nix-formatting having some trouble and some help here would be appreciated :slightly_smiling_face:
  Worst case we'll just need to ignore the red x each deps.nix update but if it blocks the merge-bot that'd be quite annoying.
2. I was thinking `# Is this still relevant in the fork?`and `# this too?`  
  if the comments and their related commented code could be either removed or added back in that'd be great
3. :+1:
