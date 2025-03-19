From: "tmm1" <tmm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_code-cursor_0.45.11_=E2=86=92_0.46.8?=
Date: Wed, 19 Mar 2025 01:07:43 +0000
Message-ID: <386176.c2735054249@nixpkgs.nixlore.dev>
In-Reply-To: <386176@nixpkgs.nixlore.dev>
References: <386176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386176#issuecomment-2735054249
X-GitHub-Login: tmm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old AppImage files are not being generated after we migrated build infrastructure. I haven't looked closely at the contents to see how the layout was affected- are there major breaking changes?

We are still experimenting with the best way to generate AppImage files... because of this the URLs will probably change again. Thus your best bet is definitely the API.

The valid platform keys are `{linux,win32,darwin}-{arm64,x86_64}`. To fetch the latest stable version, use `/updates/api/download/stable/linux-x86_64/cursor`

(Inside Cursor settings there is an option for `Beta > Update frequency: Early Access`. To coordinate this via the API would require several pieces of data from the install, which seems impractical. I can investigate making this simpler)
