From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] git: 2.44.1 -> 2.45.1
Date: Wed, 22 May 2024 13:20:15 +0000
Message-ID: <312211.c2124783257@nixpkgs.nixlore.dev>
In-Reply-To: <312211@nixpkgs.nixlore.dev>
References: <312211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312211#issuecomment-2124783257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dropped the formatting commit because I wanted to merge this PR and it just felt wrong adding so much noise to the file without any urgency. Doing the formatting in one go with a proper entry to `.git-blame-ignore-revs` is just the way to go instead of gradually introducing it to all kinds of files and creating noise and maybe even hitting some early adopter bugs which would create some extra noise in the history.
