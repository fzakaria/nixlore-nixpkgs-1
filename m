From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_ollama_0.1.31_=E2=86=92_0.1.32?=
Date: Mon, 29 Apr 2024 01:13:00 +0000
Message-ID: <304823.c2081742670@nixpkgs.nixlore.dev>
In-Reply-To: <304823@nixpkgs.nixlore.dev>
References: <304823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304823#issuecomment-2081742670
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried updating ollama, but it appears to have a problem detecting rocm libraries (similar to #297081), so it'll probably take a while for me to figure it out. I don't want to update ollama if I know it'll break the rocm build.

Was it perhaps [this](https://github.com/NixOS/nixpkgs/pull/306375)? That's fixed now and merged in NixOS Unstable, ollama 0.1.32 would be great for WizardLM 2 8x22B support
