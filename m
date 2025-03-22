From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelflasher: init at 7.11.1.0
Date: Sat, 22 Mar 2025 16:47:58 +0000
Message-ID: <387750.c2745352617@nixpkgs.nixlore.dev>
In-Reply-To: <387750@nixpkgs.nixlore.dev>
References: <387750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387750#issuecomment-2745352617
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that it would be nice if it defaulted to a valid android-tools path. Feel free to create a PR and I will test it out.

It asks you to pick a path to android-tools on the homescreen so I thought of it as a feature to let you use a specific version of android-tools for compatibility. If I'm not wrong, upstream does not default to any android-tools path either? I'm not sure if we should diverge from upstream here. Also the first step in their usage instructions is:
> First thing to do is select Android™ Platform Tools, you'd have to select where it is installed (unpacked).  If you have multiple versions, you can select another version, although it is best to always use the most recent version (The selected version will be identified and displayed.)

> Unfortunately, as you may have already noticed, since the application saves the android-tools path in a config file after the first run, any future updates to android-tools will require manually updating the android-tools path. Again, very inconvenient.

I don't really know if it's okay to use `/run/current-system/sw/bin/` in this case, but can't think of a better idea either.
