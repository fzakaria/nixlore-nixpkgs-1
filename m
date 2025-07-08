From: "samfundev" <samfundev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grayjay: Always pulls in v4, even though v7 is meant to be packaged
Date: Tue, 08 Jul 2025 16:27:47 +0000
Message-ID: <423168.c3049585959@nixpkgs.nixlore.dev>
In-Reply-To: <423168@nixpkgs.nixlore.dev>
References: <423168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423168#issuecomment-3049585959
X-GitHub-Login: samfundev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have the latest version, the app is reporting the wrong version. The developers of grayjay must manually change the version the app reports, which wasn't done until recently.

This is a bug with upstream that was fixed 4 days ago: https://gitlab.futo.org/videostreaming/Grayjay.Desktop/-/commit/404eedc4646a23c8a6cf4ccfc5bca40f2d2dc911
It should be fixed once you build a version that uses that commit.
