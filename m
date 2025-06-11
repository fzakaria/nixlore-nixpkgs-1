From: "chopper2000uk" <chopper2000uk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: remove unecessary dependency
Date: Wed, 11 Jun 2025 16:52:43 +0000
Message-ID: <411811.c2963534216@nixpkgs.nixlore.dev>
In-Reply-To: <411811@nixpkgs.nixlore.dev>
References: <411811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411811#issuecomment-2963534216
X-GitHub-Login: chopper2000uk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a stab in the dark and probably totally wrong, but does the test environment have a configured xdg desktop portal?
If not, it might be relying on the `keepassxc` package to provide the file chooser, which has now been removed in `libsForQt5.kio`. 
If that's the case is this going to be a problem for end users? Obviously biased, but personally don't think the unnecessary dependencies should be forced on everyone, not only adding to the closure size but also more frequent identical builds.
