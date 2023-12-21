From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mympd: init
Date: Thu, 21 Dec 2023 14:18:25 +0000
Message-ID: <275281.r1793061695@nixpkgs.nixlore.dev>
In-Reply-To: <275281@nixpkgs.nixlore.dev>
References: <275281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275281#pullrequestreview-1793061695
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks great to me now! Only the `DynamicUser` & `systemd.tmpfiles` dilemma is left. If we'd go with the `DynamicUser` option turned off, we might also change the `extraGroups` behavior. Let's let @pbsds a day or two to respond.
