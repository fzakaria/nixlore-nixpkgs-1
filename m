From: "igorgue" <igorgue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Wed, 16 Apr 2025 15:38:24 +0000
Message-ID: <343210.c2809978046@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-2809978046
X-GitHub-Login: igorgue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My current workflow, sadly, is with `distrobox`, I think Swift is becoming more Linux friendly though, I was happy to see `swiftly` installs and works great on NixOS just running their command, but the problem is with `swift build` and `glibc`.

I wonder if upstream can / want to deal with this instead to make the binaries themselves.

(I'm not really experienced in NixOS nor on the Swift compiler toolbox)
