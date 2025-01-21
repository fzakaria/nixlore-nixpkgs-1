From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: add ROCm and Vulkan support, rename from openai-whisper-cpp
Date: Tue, 21 Jan 2025 12:20:50 +0000
Message-ID: <365033.c2604581818@nixpkgs.nixlore.dev>
In-Reply-To: <365033@nixpkgs.nixlore.dev>
References: <365033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365033#issuecomment-2604581818
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rodfersou @lucasew I reworked the PR to patch `CMakeLists.txt` instead, which means we now have proper install targets, and proper `RPATH`.
I also added a trivial `installCheckPhase`, to make sure the built binary doesn't crash outright.
