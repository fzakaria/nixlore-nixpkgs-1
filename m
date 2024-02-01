From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Thu, 01 Feb 2024 06:17:46 +0000
Message-ID: <282377.c1920589178@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1920589178
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved some definitions around in the pipewire module to make the git diff a bit more readable. Adding a `let ... in` in the `config` definition and having to change the indentation accordingly kinda made the diff a bit messy. Hopefully this way it's nicer to review

_Edit: Accidentally duplicated some systemd service settings while rebasing. Fixed that again just now_
