From: "HippieMitch" <HippieMitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM: Can't login into plasma wayland sessions / sddm-helper exited with 1
Date: Sat, 24 Feb 2024 04:12:12 +0000
Message-ID: <287646.c1962245886@nixpkgs.nixlore.dev>
In-Reply-To: <287646@nixpkgs.nixlore.dev>
References: <287646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287646#issuecomment-1962245886
X-GitHub-Login: HippieMitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @HippieMitch what is your accounts default shell?

It is indeed Fish, but I've encountered this in Tumbleweed.  On Tumbleweed it just doesn't load from the moment Fish is set as the default shell.  In this scenario, on NixOS, it seems like it works for a time and then stops working at some random amount of logins.

EDIT:  I've switched to ZSH to test.  I'll keep an eye on it.  The last time it took a week before it happened.  The only thing I changed in my home configuration then was my cursor theme.
