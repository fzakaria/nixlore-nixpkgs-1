From: "nagi" <nagi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox: make dropboxd outlive `dropbox-cli start`
Date: Wed, 12 Jun 2024 12:46:08 +0000
Message-ID: <277422.rc1636394526@nixpkgs.nixlore.dev>
In-Reply-To: <277422.patch.8c79e5994e28@nixpkgs.nixlore.dev>
References: <277422@nixpkgs.nixlore.dev> <277422.patch.8c79e5994e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277422#discussion_r1636394526
X-GitHub-Login: nagi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix

The version needs to be updated, otherwise I see a message to the effect of "You're client is too old" when trying to log into dropbox via Firefox.

At the time of writing, it seems to be: `version = "200.4.7134";`
