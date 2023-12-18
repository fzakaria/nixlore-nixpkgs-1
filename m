From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psychopy: init at 2023.2.4
Date: Mon, 18 Dec 2023 17:04:09 +0000
Message-ID: <274862.c1861071997@nixpkgs.nixlore.dev>
In-Reply-To: <274862@nixpkgs.nixlore.dev>
References: <274862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274862#issuecomment-1861071997
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, currently it just exits with 1, no stderr or stdout.
`strace ./result/bin/psychopy 2>&1 | grep "No such file or directory"` shows lots of missing libraries and other glibc files. lots of these are for graphical purposes. the graphics related libraries in psychopy seem to be wxPython psychtoolbox and ffpyplayer but no psychotoolbox tests are run. it tells you to use some "tox" for testing now.
