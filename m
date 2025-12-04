From: "ebrensi" <ebrensi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.toml has large closure
Date: Thu, 04 Dec 2025 04:39:04 +0000
Message-ID: <387673.c3610087588@nixpkgs.nixlore.dev>
In-Reply-To: <387673@nixpkgs.nixlore.dev>
References: <387673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387673#issuecomment-3610087588
X-GitHub-Login: ebrensi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this as well.  I just want to create a toml file from an attrset and it's spending 10+ minutes building stuff.  I would think this is a relatively straightforward thing.  It's even building `coreutils` from source.  And `ffmpeg-headless` really? Just to make a `toml` file?
