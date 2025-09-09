From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.testers.runNixOSTest failure (OSError: AF_UNIX path too long) when test name is "long" on macOS
Date: Tue, 09 Sep 2025 06:56:54 +0000
Message-ID: <345911.c3269151779@nixpkgs.nixlore.dev>
In-Reply-To: <345911@nixpkgs.nixlore.dev>
References: <345911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345911#issuecomment-3269151779
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got this too. Shortening test names is a good workaround, but perhaps the way the path for the tests is constructed could be shortened so we can still use that name to convey as much context as we need to?
