From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.nvidia_x11.settings.libXNVCtrl: reconsider impure deployment
Date: Sun, 02 Jun 2024 22:09:26 +0000
Message-ID: <314289.c2144037037@nixpkgs.nixlore.dev>
In-Reply-To: <314289@nixpkgs.nixlore.dev>
References: <314289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314289#issuecomment-2144037037
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have looked at the history before posting my previous comment.  The `NV-CONTROL Protocol Version History` comment has not changed since at least `340`, so it is quite stable.  The `NV-CONTROL Protocol` also appears to be between client and `libXNVCtrl`, rather than between the library and the driver.
