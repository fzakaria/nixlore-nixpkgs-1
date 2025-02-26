From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: beets
Date: Wed, 26 Feb 2025 23:41:30 +0000
Message-ID: <385389.c2686452523@nixpkgs.nixlore.dev>
In-Reply-To: <385389@nixpkgs.nixlore.dev>
References: <385389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385389#issuecomment-2686452523
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to 079b4ca31dd8f8523c38668bd8dc61f1f8b29fbe. Seems to be the same issue as https://github.com/beetbox/beets/issues/5527.

**Edit**: further bisected to https://github.com/ImageMagick/ImageMagick/commit/d85a7583f9a96bf031941c24d774b71529de3ce0. Seems like beets upstream needs to handle the new output format.
