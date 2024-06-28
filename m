From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: allow logging in via fingerprint
Date: Fri, 28 Jun 2024 16:54:26 +0000
Message-ID: <321591.c2197311110@nixpkgs.nixlore.dev>
In-Reply-To: <321591@nixpkgs.nixlore.dev>
References: <321591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321591#issuecomment-2197311110
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wanted to note that fingerprint login was already possible before, it just didn’t work well (fingerprint would immediately fail, then reactivate and block all password login attempts until it failed again)
