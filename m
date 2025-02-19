From: "ALEX11BR" <ALEX11BR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mate-settings-daemon: schemas not taken into consideration by GSettings - its folder doesn't appear in $XDG_DATA_DIRS
Date: Wed, 19 Feb 2025 17:59:25 +0000
Message-ID: <383262.c2669379077@nixpkgs.nixlore.dev>
In-Reply-To: <383262@nixpkgs.nixlore.dev>
References: <383262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383262#issuecomment-2669379077
X-GitHub-Login: ALEX11BR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, thanks for the help.

I updated my unmerged pull request with the latest version of ThemeChanger to include `mate.mate-settings-daemon` in `buildInputs` - #383257.
