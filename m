From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp (with vulkanSupport = true)
Date: Wed, 21 May 2025 20:26:27 +0000
Message-ID: <409284.c2899149327@nixpkgs.nixlore.dev>
In-Reply-To: <409284@nixpkgs.nixlore.dev>
References: <409284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409284#issuecomment-2899149327
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if it helps anyone, the ustream commit causing this is https://github.com/ggml-org/llama.cpp/commit/09d13d94fb169093095416ac6323551c37b75339 (https://github.com/ggml-org/llama.cpp/pull/13263)
