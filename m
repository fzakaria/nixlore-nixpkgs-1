From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam/u2f: implement RFC0042
Date: Tue, 13 Aug 2024 06:16:06 +0000
Message-ID: <276106.c2285419112@nixpkgs.nixlore.dev>
In-Reply-To: <276106@nixpkgs.nixlore.dev>
References: <276106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276106#issuecomment-2285419112
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Accepting freeform configuration with little to no validation (in nix code) is kind of the point of RFC 42.

Let's see if it's possible to do a runtime check during the build, otherwise a simple assertion for this particular case should be enough.
