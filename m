From: "triarius" <triarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Install app on macOS for neovide
Date: Wed, 12 Jun 2024 12:23:55 +0000
Message-ID: <319061.c2162876400@nixpkgs.nixlore.dev>
In-Reply-To: <319061@nixpkgs.nixlore.dev>
References: <319061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319061#issuecomment-2162876400
X-GitHub-Login: triarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the informative comments @matteo-pacini. Looks I was a bit premature in making this PR. I thought it would work because I followed what was done in https://github.com/NixOS/nixpkgs/blob/57d6973abba7ea108bac64ae7629e7431e0199b6/pkgs/applications/terminal-emulators/alacritty/default.nix#L94-L98, and it did indeed work on my machine. I'll educate myself a bit, and hopefully I can fix this. Meanwhile, I'll mark this PR as a draft.
