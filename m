From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unicon: 11.7 -> 13.2-unstable-2025-06-02
Date: Tue, 01 Jul 2025 06:15:43 +0000
Message-ID: <415118.c3021993109@nixpkgs.nixlore.dev>
In-Reply-To: <415118@nixpkgs.nixlore.dev>
References: <415118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415118#issuecomment-3021993109
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the aarch64 build failed on ofborg: https://logs.ofborg.org/?key=nixos/nixpkgs.415118&attempt_id=431174f2-3539-4949-a637-2a5c71cebfc5
I also noticed this locally, it seems to be flaky. Any ideas if the (i assume) test failure can be fixed/disabled?
