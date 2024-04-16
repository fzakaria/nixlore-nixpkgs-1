From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ydotool: refactor ; nixos/ydotool: init module & nixosTest
Date: Tue, 16 Apr 2024 08:08:50 +0000
Message-ID: <303745.c2058492747@nixpkgs.nixlore.dev>
In-Reply-To: <303745@nixpkgs.nixlore.dev>
References: <303745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303745#issuecomment-2058492747
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a VM test could be written to verify that the module works as expected? Just loading up a WM or app, using the tool to click on something and verifying via console output / pgrep / OCR that something actually happened.
