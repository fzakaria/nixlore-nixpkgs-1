From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.47 -> 3.1.50
Date: Tue, 02 Jan 2024 16:52:39 +0000
Message-ID: <269904.c1874282215@nixpkgs.nixlore.dev>
In-Reply-To: <269904@nixpkgs.nixlore.dev>
References: <269904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269904#issuecomment-1874282215
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@willcohen LLVM HEAD not being available doesn't seem to be the problem to me, since 3.1.50 explicitly states it uses 17.0.4? *If* the LLVM update is the issue, emscripten 3.1.49 should work, right?
