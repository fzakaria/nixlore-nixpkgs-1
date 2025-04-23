From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: question mark in check flag causes flag to be ignored
Date: Wed, 23 Apr 2025 07:14:58 +0000
Message-ID: <400979.c2823291987@nixpkgs.nixlore.dev>
In-Reply-To: <400979@nixpkgs.nixlore.dev>
References: <400979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400979#issuecomment-2823291987
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is interpreting shell globs where it shouldn't.
