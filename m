From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: Fix spam-filter missing from `/etc`
Date: Sun, 06 Jul 2025 10:48:53 +0000
Message-ID: <422909.c3041309283@nixpkgs.nixlore.dev>
In-Reply-To: <422909@nixpkgs.nixlore.dev>
References: <422909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422909#issuecomment-3041309283
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: @diogotcorreia I've seen you've adjusted the spam-filter topic in #412054. I can't pin-point the exact commit, but stalwart isn't shipping the rules through the Rust build any longer.

(CC also @provokateurin)
