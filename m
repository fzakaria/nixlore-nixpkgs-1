From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs_{18,20}: fix build with LLVM 19
Date: Tue, 19 Nov 2024 23:38:52 +0000
Message-ID: <356408.c2486987601@nixpkgs.nixlore.dev>
In-Reply-To: <356408@nixpkgs.nixlore.dev>
References: <356408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356408#issuecomment-2486987601
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aduh95 gentle ping, if you don’t mind taking a look at this :) I feel pretty confident about the V8 backports but would like to understand why the vendored Zlib is getting used at all.
