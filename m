From: "arbv" <arbv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp (with vulkanSupport = true)
Date: Sun, 27 Jul 2025 18:33:31 +0000
Message-ID: <409284.c3124616104@nixpkgs.nixlore.dev>
In-Reply-To: <409284@nixpkgs.nixlore.dev>
References: <409284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409284#issuecomment-3124616104
X-GitHub-Login: arbv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is still an issue.

Also, I think it would have been great to have a separate `llama-cpp-vulkan` package to avoid building it on lower-end devices (like SBCs), but that is a completely different discussion.
