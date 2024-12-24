From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.64 -> 3.1.73
Date: Tue, 24 Dec 2024 16:38:44 +0000
Message-ID: <343743.c2561279858@nixpkgs.nixlore.dev>
In-Reply-To: <343743@nixpkgs.nixlore.dev>
References: <343743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343743#issuecomment-2561279858
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a quick note here, 3.1.74 will require https://github.com/llvm/llvm-project/commit/c3536b263f253a69fb336fb0617ee33a01a5c5dd.patch to either be backported to LLVM 19, or will need to wait to depend the LLVM 20 release. Now that emscripten's working again, I don't think this smaller version bump is totally critical. Additionally, the release after this will be emscripten 4.0, so I'm inclined to focus my effort on working on that in the new year.
