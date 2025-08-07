From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin and bitcoin-knots (gpg) verification
Date: Thu, 07 Aug 2025 15:31:09 +0000
Message-ID: <425555.c3164716063@nixpkgs.nixlore.dev>
In-Reply-To: <425555@nixpkgs.nixlore.dev>
References: <425555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425555#issuecomment-3164716063
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:

- The keys used for verification can now be selected via an input attribute.
- The checksum signatures are verified with each of the keys, one at a time.
- The checksum is verified only for the source tarball; The other files in the checksum file are excluded.

For now, I simply selected a few keys without using any criteria, but if you have specific keys (*.gpg files) you want to use, let me know. My email is in the maintainer's list, which you can use if you don't want to post your selection here.
