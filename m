From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_ollama_0.1.31_=E2=86=92_0.1.32?=
Date: Thu, 18 Apr 2024 11:51:30 +0000
Message-ID: <304823.c2063684141@nixpkgs.nixlore.dev>
In-Reply-To: <304823@nixpkgs.nixlore.dev>
References: <304823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304823#issuecomment-2063684141
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried updating ollama, but it appears to have a problem detecting rocm libraries (similar to #297081), so it'll probably take a while for me to figure it out. I don't want to update ollama if I know it'll break the rocm build.
