From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp (with cudaSupport enabled)
Date: Sat, 18 Nov 2023 07:44:53 +0000
Message-ID: <266184.c1817427276@nixpkgs.nixlore.dev>
In-Reply-To: <266184@nixpkgs.nixlore.dev>
References: <266184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266184#issuecomment-1817427276
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works! Although it seems like if these options are mutually exclusive, it should be expressed in the module's logic itself with some asserts or something.
