From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.rucio: init at 32.8.6
Date: Sun, 25 May 2025 04:17:46 +0000
Message-ID: <410379.c2907598777@nixpkgs.nixlore.dev>
In-Reply-To: <410379@nixpkgs.nixlore.dev>
References: <410379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410379#issuecomment-2907598777
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How could we test the `rucio` package?

It needs to be configured to authenticate to a specific instance (provide a `$RUCIO_HOME/etc/rucio.cfg`). I couldn't find examples of any that are generally accessible.
