From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-keyring-pass
Date: Thu, 31 Oct 2024 08:12:44 +0000
Message-ID: <352426.c2449281386@nixpkgs.nixlore.dev>
In-Reply-To: <352426@nixpkgs.nixlore.dev>
References: <352426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352426#issuecomment-2449281386
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's keyring-pass that's failing to build, not keyring. Please close [jaraco/keyring#701](https://github.com/jaraco/keyring/issues/701) asap.

Not sure why it surfaced only recently, but it seems to be a `keyring` bug introduced in `25.4.0` and [fixed in `25.4.1`](https://github.com/jaraco/keyring/blob/1119d7b6c7cc69ef42101f26f9d7a3a62a2e0373/NEWS.rst#v2541), I have confirmed it by updating `keyring` alone to the next minor version
