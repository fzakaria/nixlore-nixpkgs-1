From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-discord-ipc-bridge: add support for darwin hosts
Date: Thu, 18 Dec 2025 20:59:37 +0000
Message-ID: <393891.c3672195269@nixpkgs.nixlore.dev>
In-Reply-To: <393891@nixpkgs.nixlore.dev>
References: <393891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393891#issuecomment-3672195269
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would love some feedback as I'm sure I did not implement this in the most idiomatic way, but I think the general idea is good (and it makes sense to enforce `platforms` for the host). I'm keeping the `darwinSupport` patch and `mingwW64`/`mingw32` separate for semantic reasons only (I don't think it would make sense that "the 64-bit version only works on Darwin" and "the 32-bit version only works on Linux").
