From: "mayjs" <mayjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: Incomplete photo export in darktable-cli without OpenCL
Date: Sat, 31 May 2025 08:35:59 +0000
Message-ID: <403954.c2924690858@nixpkgs.nixlore.dev>
In-Reply-To: <403954@nixpkgs.nixlore.dev>
References: <403954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403954#issuecomment-2924690858
X-GitHub-Login: mayjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I just tested it, compiling a simple C program with GCC and OpenMP enabled will NOT enable dynamic thread number adjustment by default, so something else must cause it to be enabled for darktable-cli.
