From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/common/x11.nix: Fix IceWM theme
Date: Tue, 13 May 2025 14:59:51 +0000
Message-ID: <406765.c2876881405@nixpkgs.nixlore.dev>
In-Reply-To: <406765@nixpkgs.nixlore.dev>
References: <406765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406765#issuecomment-2876881405
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's prove that this fixes an issue by attempting to run one of my tests that currently gets stuck on OCR taking way to long:

@ofborg test lomiri-calendar-app
