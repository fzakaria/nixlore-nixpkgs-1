From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bk: init at 0.6.0
Date: Sun, 12 Nov 2023 16:05:47 +0000
Message-ID: <266324.c1807169572@nixpkgs.nixlore.dev>
In-Reply-To: <266324@nixpkgs.nixlore.dev>
References: <266324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266324#issuecomment-1807169572
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was indeed an artifact of my initial attempt to build a manpage with `pandoc`, but I found pandoc is a bit heavy as a dependency for the little plus on info that could be gained from the README. Seems I did a bad job with cleaning up :confused:
~~What I miss when looking at the readme as a man page would be a reference to the original repo, should this take the effort to add this to the manpake with `sed`?~~ Just appanded the repo info to the man page during the postBuild stage.
