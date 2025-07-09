From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: 2.4.7 -> 2.4.8; libgcrypt: 2.10.3 -> 2.11.1
Date: Wed, 09 Jul 2025 14:46:00 +0000
Message-ID: <423797.c3052944354@nixpkgs.nixlore.dev>
In-Reply-To: <423797@nixpkgs.nixlore.dev>
References: <423797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423797#issuecomment-3052944354
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gpgme should probably also be updated, but this introduces a new component for its C++ wrapper (gpgmepp). I currently don't have the time to switch all packages using this.
