From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorscan: fix cross-compile
Date: Thu, 02 Jan 2025 10:17:39 +0000
Message-ID: <370171.c2567543675@nixpkgs.nixlore.dev>
In-Reply-To: <370171@nixpkgs.nixlore.dev>
References: <370171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370171#issuecomment-2567543675
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think your #370169 is the better approach. If you add `ragel` to `nativeBuildInputs` there and make vectorscan unconditional, I can drop the rspamd changes in this PR.
