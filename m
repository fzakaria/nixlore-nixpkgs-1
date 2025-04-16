From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpauth: drop unused libsoup dependency
Date: Wed, 16 Apr 2025 09:20:57 +0000
Message-ID: <399139.c2808945795@nixpkgs.nixlore.dev>
In-Reply-To: <399139@nixpkgs.nixlore.dev>
References: <399139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399139#issuecomment-2808945795
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but we have various things depending on webkitgtk rust crate (basically all tauri apps), and none list libsoup explicitly. This shouldn't either - and *certainly* not the `2_4` version.
