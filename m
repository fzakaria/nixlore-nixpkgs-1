From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: pull upstream flake changes
Date: Thu, 22 Feb 2024 17:10:46 +0000
Message-ID: <289513.r1896403816@nixpkgs.nixlore.dev>
In-Reply-To: <289513@nixpkgs.nixlore.dev>
References: <289513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289513#pullrequestreview-1896403816
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please integrate the changes from https://github.com/ggerganov/llama.cpp/pull/5311, then we can test on x86_64-linux, x86_64-darwin, and aarch64-darwin, ensure it works, then check it in.

https://github.com/NixOS/nixpkgs/pull/289513/files#r1493855899 also needs to be addressed in the nixpkgs context.
