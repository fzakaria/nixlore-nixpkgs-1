From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Thu, 04 Apr 2024 22:49:09 +0000
Message-ID: <293838.c2038402773@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2038402773
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's possible, checking that sourceProvence isSource

this is another assumption that can be broken easily. 

- `sourceProvenance == fromSource` does not imply it "evaluates" in all platforms. What about  assembly?

- `sourceProvenance == binaryNativeCode` does not imply it does not "evaluate" in all platforms. What about object files for Windows that are used in forensics and pentesting? 

  Indeed we can argue font glyphs are exactly like that.

(currently I am more inclined to an "outside nix" approach (scripting, manual fixup, treewide, small steps), *in case someone asks me*.)
