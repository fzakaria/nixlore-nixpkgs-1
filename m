From: "Kezerber" <Kezerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_local-ai_2.23.0_=E2=86=92_2.24.2?=
Date: Sun, 22 Dec 2024 15:59:11 +0000
Message-ID: <367394.c2558501732@nixpkgs.nixlore.dev>
In-Reply-To: <367394@nixpkgs.nixlore.dev>
References: <367394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367394#issuecomment-2558501732
X-GitHub-Login: Kezerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, the newer LocalAI Makefile has:
```
ifeq ($(BUILD_TYPE),vulkan)
	CMAKE_ARGS+=-DGGML_VULKAN=1
endif
```

And stablediffusion.cpp can be built with Vulkan support, could that be added to the nix configuration please? At least as an override if not by default.
