From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add patchAntBuildfilesHook and use (almost) treewide
Date: Sat, 09 Mar 2024 15:45:36 +0000
Message-ID: <294516.c1986892952@nixpkgs.nixlore.dev>
In-Reply-To: <294516@nixpkgs.nixlore.dev>
References: <294516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294516#issuecomment-1986892952
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just the fact that it's not always build.xml which contain xml build instructions can cause problems, if we miss a jar task in that file. 

What if the setupHook took a list of files to patch, and defaulted to `[ "build.xml" ]`?

(If you don't like the setupHook idea, I'll shut up -- even as a tree-wide patch, this PR only touches 13 files.)
