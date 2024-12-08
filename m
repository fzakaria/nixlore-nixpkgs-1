From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hardened-chromium: init at 130.0.6723.69
Date: Sun, 08 Dec 2024 18:16:11 +0000
Message-ID: <352208.c2526299198@nixpkgs.nixlore.dev>
In-Reply-To: <352208@nixpkgs.nixlore.dev>
References: <352208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352208#issuecomment-2526299198
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notice you didn't add yourself as a maintainer for this package.

Are you really ready to commit to meaningfully follow the release cycle of a security focused browser product? Because if not I suggest to simply not package it, so that nixpkgs will not ship with insecure browsers going forward.

Also, the upstream is currently on [131.0.6778.108](https://chromereleases.googleblog.com/2024/12/stable-channel-update-for-desktop.html) since December 3rd, while hardened-chromium has not caught up yet.
