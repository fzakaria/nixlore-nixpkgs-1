From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: add libpipewire for audio sharing
Date: Wed, 15 May 2024 19:59:36 +0000
Message-ID: <312014.r2058895214@nixpkgs.nixlore.dev>
In-Reply-To: <312014@nixpkgs.nixlore.dev>
References: <312014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312014#pullrequestreview-2058895214
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

this shouldn't be needed as [when a build input has a dev output, it's automatically used](https://nixos.org/manual/nixpkgs/stable/#sec-multiple-outputs-using-split-packages)

venmic's audio sharing also works as expected last time i checked; is it not for you?
