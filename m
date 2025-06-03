From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: remove unecessary dependency
Date: Tue, 03 Jun 2025 19:58:44 +0000
Message-ID: <411811.c2936968734@nixpkgs.nixlore.dev>
In-Reply-To: <411811@nixpkgs.nixlore.dev>
References: <411811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411811#issuecomment-2936968734
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a neat side-effect, this fixes build on darwin which currently fails due to a transitive dependency on the broken `gpgme`. This is why I'd like a backport to 25.05 as well.
