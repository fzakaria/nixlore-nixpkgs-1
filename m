From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting Things Gnome synchronisation methods can't be added
Date: Sun, 19 May 2024 19:40:28 +0000
Message-ID: <312977.c2119339453@nixpkgs.nixlore.dev>
In-Reply-To: <312977@nixpkgs.nixlore.dev>
References: <312977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312977#issuecomment-2119339453
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a purely graphical problem.

One thing I tried to fix it, inspired by https://stackoverflow.com/questions/35794241/meld-gi-glib-gerror-icon-meld-change-apply-right-not-present-in-theme-wha#53890252, is to put `gnome-icon-theme` in `propagatedBuildInputs` but that didn't work.
