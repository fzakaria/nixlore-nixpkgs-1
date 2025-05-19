From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tkcon: init at 2.8
Date: Mon, 19 May 2025 00:49:36 +0000
Message-ID: <387843.c2889330741@nixpkgs.nixlore.dev>
In-Reply-To: <387843@nixpkgs.nixlore.dev>
References: <387843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387843#issuecomment-2889330741
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a shame this got closed, I would have installed it. Also, this is a newer and better version than the one I found on my own (https://github.com/wjoye/tkcon).

OTOH, I'm not sure how heavily I'd be using tkcon, currently `eltclsh` seems to have better completion.

### Miscellaneous notes that may or may not be useful to others:

tkcon works fine for me on a Mac with Nix's `wish`.

It can be run by cloning the repo and running `wish path/to/tkcon.tcl`.

I had to configure a light background color as follows:

```tcl
# In ~/.tkconrc. Needed if Wish detects a dark theme and uses a dark
# background, since font colors in TKCon are hard-coded to be visible on
# a light background.
set ::tkcon::COLOR(bg) #DDDDEE
```
