From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: kDrive
Date: Tue, 24 Mar 2026 02:00:21 +0000
Message-ID: <380995.c4114862251@nixpkgs.nixlore.dev>
In-Reply-To: <380995@nixpkgs.nixlore.dev>
References: <380995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380995#issuecomment-4114862251
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone subscribed to this issue is interested, I've built an updated version of the kDrive package to the latest version available (3.8.3). The code is available on my nixpkgs fork: https://github.com/nicolas-goudry/nixpkgs/blob/cffaf17d8ecd16651d1222afaa730d5b2273481c/pkgs/by-name/kd/kdrive/package.nix.

Sadly, the [authentication webview issue](https://github.com/Infomaniak/desktop-kDrive/issues/191) is still there, but the app is working fine as with the previous version.
