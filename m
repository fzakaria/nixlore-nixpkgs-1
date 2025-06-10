From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: disable memlocking when building with PAM support
Date: Tue, 10 Jun 2025 16:48:20 +0000
Message-ID: <411653.c2959975062@nixpkgs.nixlore.dev>
In-Reply-To: <411653@nixpkgs.nixlore.dev>
References: <411653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411653#issuecomment-2959975062
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, if we can find a NixOS test that we can add to the passthru that already reproduces it (perhaps with some weird PAM modules) that may be another option.
