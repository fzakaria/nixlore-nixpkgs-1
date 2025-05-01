From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim-unwrapped: attribute 'maintainers' missing
Date: Thu, 01 May 2025 20:52:32 +0000
Message-ID: <402998.c2845750456@nixpkgs.nixlore.dev>
In-Reply-To: <402998@nixpkgs.nixlore.dev>
References: <402998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402998#issuecomment-2845750456
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wasn't that changed  in https://github.com/NixOS/nixpkgs/commit/05580f4b4433fda48fff30f60dfd303d6ee05d21 ? I'm not sure what you're asking us to change, all of a sudden. 

On master, the wrapper is inheriting teams https://github.com/nixos/nixpkgs/blob/master/pkgs/applications/editors/neovim/wrapper.nix#L367-L367

Looking at the bug template system output, is this an issue with mixing nixpkgs revisions?
