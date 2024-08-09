From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue with ALSA when enabled via PipeWire
Date: Fri, 09 Aug 2024 18:03:24 +0000
Message-ID: <330606.c2278470109@nixpkgs.nixlore.dev>
In-Reply-To: <330606@nixpkgs.nixlore.dev>
References: <330606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330606#issuecomment-2278470109
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently I updated my flake configuration inputs and lost any sound devices with pipewire, probably it's the same problem. BTW option `hardware.alsa.enablePersistence` is now deleted from 24.05 but not from unstable.

Update: found an issue #330685, kernel update solved no sound devices
