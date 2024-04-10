From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cpupower-gui launches through CLI but fails to launch through .desktop file
Date: Wed, 10 Apr 2024 20:51:37 +0000
Message-ID: <303084.c2048415739@nixpkgs.nixlore.dev>
In-Reply-To: <303084@nixpkgs.nixlore.dev>
References: <303084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303084#issuecomment-2048415739
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that the `.desktop` file has `Exec=gapplication launch org.rnd2.cpupower_gui`.
This went unnoticed on my end because I have `glib` installed system-wide.

However I'm not familiar enough with the Gnome ecosystem to tell if it's ok to add `glib` to `propagatedBuildInputs` or if a different direction should be taken.
Will try to ask around/investigate.
