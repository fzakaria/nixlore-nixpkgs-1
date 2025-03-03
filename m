From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydralauncher: init at 3.2.3
Date: Mon, 03 Mar 2025 05:48:58 +0000
Message-ID: <347781.c2693341744@nixpkgs.nixlore.dev>
In-Reply-To: <347781@nixpkgs.nixlore.dev>
References: <347781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347781#issuecomment-2693341744
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This software looks sketchy as hell. I'm against merging this, especially that the PR doesn't add a source build but rather unpacks an appimage. It's also taken from a release not from CI so its trivial to replace it with a backdoored version. From me a strong NAK
