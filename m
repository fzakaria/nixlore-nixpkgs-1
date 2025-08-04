From: "nabijaczleweli" <nabijaczleweli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: httplz
Date: Mon, 04 Aug 2025 18:55:10 +0000
Message-ID: <418860.c3151983870@nixpkgs.nixlore.dev>
In-Reply-To: <418860@nixpkgs.nixlore.dev>
References: <418860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418860#issuecomment-3151983870
X-GitHub-Login: nabijaczleweli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, "heretic" is certainly new

most of these don't deserve dignification through response since your mind is already made up in both content and framing but you will do well to note that AFAICT *every* known vulnerability has been mitigated, does not apply, or is provably not triggerable; I invite you to log .cargo/audit.toml, they seem to all have rationales or be attached to the patches that fix them. Since you asked so nicely, I also re-evaluated #170, and we're now vendoring enough of the dependencies that we can prune time altogether, which I've now done
