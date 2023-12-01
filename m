From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 5.264.1 -> 6.338.1
Date: Fri, 01 Dec 2023 13:22:03 +0000
Message-ID: <269415.c1836111369@nixpkgs.nixlore.dev>
In-Reply-To: <269415@nixpkgs.nixlore.dev>
References: <269415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269415#issuecomment-1836111369
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you're rebuilding everything that depends on ffmpeg. That'll take a day or two even on a very powerful machine. Don't bother.

Test that you can use ffmpeg with libplacebo just like before, that's good enough.

Speaking of needing to build a ton of packages, this needs to go to staging. Please consult CONTRIBUTING.md on how to do that without pinging all codeowners.
