From: "vandrw" <vandrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] hexpatch: init at 1.9.3
Date: Thu, 03 Oct 2024 10:38:21 +0000
Message-ID: <346040.c2391081985@nixpkgs.nixlore.dev>
In-Reply-To: <346040@nixpkgs.nixlore.dev>
References: <346040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346040#issuecomment-2391081985
X-GitHub-Login: vandrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @AndersonTorres. Thanks a lot for reviewing this! I've implemented your suggestions, and I made a new commit. Please let me know if anything else needs adjustment now.

Regarding hexpatch, it requires [MSVC](https://visualstudio.microsoft.com/visual-cpp-build-tools/) on Windows, and [Xcode Command Line Tools](https://developer.apple.com/) on macOS. I used LLVM in this case, but is there another way to call these specifically? I think it could potentially improve build time on these platforms, but I was not sure.
