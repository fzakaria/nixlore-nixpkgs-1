From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix a symlink and use a smaller rocm path
Date: Sun, 24 Mar 2024 15:32:05 +0000
Message-ID: <298575.c2016845666@nixpkgs.nixlore.dev>
In-Reply-To: <298575@nixpkgs.nixlore.dev>
References: <298575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298575#issuecomment-2016845666
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant other people testing that ollama correctly uses rocm on their machine (instead of falling back to cpu), which can't practically be tested in the cloud.

if you mean `ollama.passthru.tests`, that should have errored on all systems if the nixos tests ran. `nix-build -A ollama.passthru.tests` correctly returns an error when building #296309 locally, but ofborg was all green. So I don't think it's running the nixos service test.
