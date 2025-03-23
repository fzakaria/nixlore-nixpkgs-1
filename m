From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Sun, 23 Mar 2025 18:21:16 +0000
Message-ID: <386514.c2746351917@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#issuecomment-2746351917
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I had to also do `gh ch 386514`, now it works. But I actually thought there is more to it. Like, how do you know what to include and what not to include? I thought it would auto-fetch from some magical place all the packages that are need to be updated to some specific version specified in some dependency file in the GNOME repo. Maybe like a fancy update button that will re-fetch everything that is needed and create all the commits, after which you only need to push the commits, and you're done.
