From: "john-shaffer" <john-shaffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srvc: drop
Date: Tue, 10 Sep 2024 13:38:39 +0000
Message-ID: <340931.c2340821769@nixpkgs.nixlore.dev>
In-Reply-To: <340931@nixpkgs.nixlore.dev>
References: <340931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340931#issuecomment-2340821769
X-GitHub-Login: john-shaffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I was. The project has been abandoned by the company and has no outside contributors. I did try to fix the upstream first, but I could not get the darwin build to succeed and I wasn't able to debug it.

It's still usable via `nix run github:insilica/rs-srvc`, since that uses an older rust version.
