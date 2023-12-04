From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdigidoc: 4.2.12 -> 4.4.0
Date: Mon, 04 Dec 2023 15:49:23 +0000
Message-ID: <261811.c1838928281@nixpkgs.nixlore.dev>
In-Reply-To: <261811@nixpkgs.nixlore.dev>
References: <261811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261811#issuecomment-1838928281
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be backported to 23.11 - the old version of qdigidoc complains about an outdated certificate when trying to sign something.
