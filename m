From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mir: 2.15.0 -> 2.17.0
Date: Fri, 07 Jun 2024 09:42:09 +0000
Message-ID: <270760.c2154480383@nixpkgs.nixlore.dev>
In-Reply-To: <270760@nixpkgs.nixlore.dev>
References: <270760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270760#issuecomment-2154480383
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the qtmir issue isn't getting fixed just yet. I'll change this to include an init of a held-back `mir_2_15` for qtmir, just so we're not eternally held back by this.
