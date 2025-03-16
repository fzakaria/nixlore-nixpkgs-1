From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mixRelease fails when cross compiling under QEMU
Date: Sun, 16 Mar 2025 15:02:06 +0000
Message-ID: <390192.c2727487628@nixpkgs.nixlore.dev>
In-Reply-To: <390192@nixpkgs.nixlore.dev>
References: <390192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390192#issuecomment-2727487628
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If that isn't possible, enabling this flag on something more coarse-grained, like detecting simply that we're in a cross-compilation might still be a better end user experience (if even that can be detected). I'm not sure what the disadvantage to enabling this flag is, I believe it only applies to the build so I think at worst it could make builds slightly slower.

Sounds like a good idea to me. Not sure if it can be done easily however.
