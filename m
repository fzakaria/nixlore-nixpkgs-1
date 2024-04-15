From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Chirpstack packages
Date: Mon, 15 Apr 2024 04:25:59 +0000
Message-ID: <298209.c2054985193@nixpkgs.nixlore.dev>
In-Reply-To: <298209@nixpkgs.nixlore.dev>
References: <298209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298209#issuecomment-2054985193
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the branch:

- Rebase to `master`
- Reformatted with RFC166-style nixfmt
- Added `passthru.updateScript`
- Use Git tags for `fetchFromGitHub`'s `rev` attribute
