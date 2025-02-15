From: "schra" <schra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: add meta.mainProgram
Date: Sat, 15 Feb 2025 16:44:33 +0000
Message-ID: <382325.c2660998440@nixpkgs.nixlore.dev>
In-Reply-To: <382325@nixpkgs.nixlore.dev>
References: <382325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382325#issuecomment-2660998440
X-GitHub-Login: schra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh indeed. I think I overlooked the other executables in the derivation because they are symlinks

> I agree that this doesn't make sense. You can do `lib.getExe' pkgs.clang-tools "clangd"`.

Thanks, I will use that.
