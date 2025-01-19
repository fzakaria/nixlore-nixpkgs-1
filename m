From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Pomotroid
Date: Sun, 19 Jan 2025 12:55:22 +0000
Message-ID: <375036.c2600848750@nixpkgs.nixlore.dev>
In-Reply-To: <375036@nixpkgs.nixlore.dev>
References: <375036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375036#issuecomment-2600848750
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot package Pomotroid since upstream uses [Electron 11](https://www.electronjs.org/docs/latest/tutorial/electron-timelines#timeline), which is insecure and EOL.
