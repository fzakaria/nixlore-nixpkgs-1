From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pkgs/top-level/config.nix: add selinux support
Date: Sun, 06 Apr 2025 07:08:56 +0000
Message-ID: <396168.r2745058090@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168#pullrequestreview-2745058090
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd prefer if this would sit in a downstream branch until at least we have something working. All these global options in there are enabling support for something that's tested somehow, and this is not.

Adding this option without being tested or doing something will just cause things to be cargo-culted along. I'd prefer this to be worked on as a longer-running draft PR.
