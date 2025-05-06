From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autopsy : problem with sleuth kit JNI. Test Call failed, missing library being looked up in /tmp
Date: Tue, 06 May 2025 15:03:13 +0000
Message-ID: <338870.c2854904184@nixpkgs.nixlore.dev>
In-Reply-To: <338870@nixpkgs.nixlore.dev>
References: <338870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338870#issuecomment-2854904184
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any news? Is there a PR on it? @AkechiShiro is it needed only to add `sleuthkit` as dependency and nothing more? When I run Autopsy also with that dependency, on NixOS KDE 24.11, it seems to stuck at "Starting modules..." banner.

UPDATE: funny thing... there is a confirmation window BEHIND the banner... so if a user is not aware, it will hang forever: https://github.com/sleuthkit/autopsy/issues/6980

We can wrap binary to use `--nosplash`.
