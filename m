From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.llvm.libc
Date: Fri, 03 Jan 2025 01:22:21 +0000
Message-ID: <368672.c2568584576@nixpkgs.nixlore.dev>
In-Reply-To: <368672@nixpkgs.nixlore.dev>
References: <368672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368672#issuecomment-2568584576
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note, to make the cc-wrapper logic of #370435 robust (i.e. to get rid of the `extraBuildCommands` that adds libcxx flags to the C compiler), I really want to do a one-line change to `cc-wrapper.sh`, but I would have to rebuild the entire world for that so perhaps not yet :sweat_smile:
