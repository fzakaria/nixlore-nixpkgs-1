From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK32: fix console crash
Date: Fri, 24 Nov 2023 14:04:14 +0000
Message-ID: <269587.c1825722027@nixpkgs.nixlore.dev>
In-Reply-To: <269587@nixpkgs.nixlore.dev>
References: <269587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269587#issuecomment-1825722027
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

based on the patch applying and it not breaking KiCad i have no objections to this

i however cannot reproduce the issues linked to
`kicad-cli sch export svg` works fine (KiCad 7.0.9 in addition to `nixos-unstable`)
and veracrypt 1.26.7 builds

is anything in nixpkgs affected by this issue?
