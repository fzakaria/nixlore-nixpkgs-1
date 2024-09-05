From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixpkgs-manual.lib-docs (aarch64-darwin)
Date: Thu, 05 Sep 2024 17:11:01 +0000
Message-ID: <339808.c2332245240@nixpkgs.nixlore.dev>
In-Reply-To: <339808@nixpkgs.nixlore.dev>
References: <339808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339808#issuecomment-2332245240
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't reproduce this, either with the sandbox option or without. I suspect this has nothing to do with `nixpkgs-manual` and something to do with your Nix installation.

I tried on `aarch64-darwin` with both Lix 2.90 and Nix 2.18, and on `x86_64-darwin` with Nix 2.24.
