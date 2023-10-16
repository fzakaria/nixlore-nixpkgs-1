From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-audit: add test of audited configuration
Date: Mon, 16 Oct 2023 09:59:12 +0000
Message-ID: <261356.c1764130543@nixpkgs.nixlore.dev>
In-Reply-To: <261356@nixpkgs.nixlore.dev>
References: <261356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261356#issuecomment-1764130543
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cab we add that as a passthru to the package?

Do you mean I should keep the tests where they are, and add a reference to them in the package, or move them? I guess the latter, but I'm not too sure about the differences between nixos and package tests.
