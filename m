From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sanitiseHeaderPathsHook: init
Date: Sat, 12 Jul 2025 21:55:33 +0000
Message-ID: <418819.c3066093138@nixpkgs.nixlore.dev>
In-Reply-To: <418819@nixpkgs.nixlore.dev>
References: <418819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418819#issuecomment-3066093138
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi’s patch (which I hadn’t seen before) does seem like it should work. But it doesn’t help for Darwin, or apparently for WebKitGTK – both of which use LLVM. So I guess we’d need to patch Clang too, or else find a cleaner way of doing this.
