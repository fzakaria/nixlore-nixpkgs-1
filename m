From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uhdm, surelog 1.83 -> 1.84
Date: Mon, 02 Sep 2024 04:01:47 +0000
Message-ID: <332963.c2323769097@nixpkgs.nixlore.dev>
In-Reply-To: <332963@nixpkgs.nixlore.dev>
References: <332963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332963#issuecomment-2323769097
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, `uhdm` does build. It's `surelog` the one that has been failing on Darwin, but it was already broken:

https://hydra.nixos.org/job/nixpkgs/trunk/surelog.x86_64-darwin
