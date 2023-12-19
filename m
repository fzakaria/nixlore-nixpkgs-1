From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve-ng: unbreak.
Date: Tue, 19 Dec 2023 12:18:39 +0000
Message-ID: <275390.c1862656353@nixpkgs.nixlore.dev>
In-Reply-To: <275390@nixpkgs.nixlore.dev>
References: <275390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275390#issuecomment-1862656353
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I know that doesn’t really work with PVP, but this is mainly an end user binary, so can we maybe update the version attribute to the usual "...-unstable" which we use throughout nixpkgs? Shipping this as "1.0.0" is confusing.
