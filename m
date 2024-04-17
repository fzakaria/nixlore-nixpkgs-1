From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ydotool: refactor ; nixos/ydotool: init module & nixosTest
Date: Wed, 17 Apr 2024 06:15:19 +0000
Message-ID: <303745.c2060457206@nixpkgs.nixlore.dev>
In-Reply-To: <303745@nixpkgs.nixlore.dev>
References: <303745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303745#issuecomment-2060457206
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example yeah (sorry, typo'd earlier). Like using ydotool to click on a starter menu and checking with OCR if any of its contents are displayed. Or just a tty session, sending the inputs for `touch somefile\n` via ydotool and waiting for the file to appear. But I think mouse usage would be more useful in the case of VM tests.
