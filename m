From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: remove stdenv.cc.cc from runtimeDeps
Date: Mon, 11 Nov 2024 00:50:45 +0000
Message-ID: <354924.c2467031644@nixpkgs.nixlore.dev>
In-Reply-To: <354924@nixpkgs.nixlore.dev>
References: <354924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354924#issuecomment-2467031644
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Though I don't think we should backport, it's just a super minor fix. People will get this in <1 month when they update to 24.11. I don't see how but if this does *somehow* break, we wouldn't want that to happen on stable ;)
