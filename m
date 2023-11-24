From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] bcachefs in NixOS
Date: Fri, 24 Nov 2023 22:12:51 +0000
Message-ID: <269580.c1826110691@nixpkgs.nixlore.dev>
In-Reply-To: <269580@nixpkgs.nixlore.dev>
References: <269580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269580#issuecomment-1826110691
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bcachefs-tools needs some improvements here too, a command so that we don't race with udev and a degraded timeout maybe.
