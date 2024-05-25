From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Sat, 25 May 2024 04:52:47 +0000
Message-ID: <297434.c2130761941@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2130761941
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

1. ly is rewritten in zig in newest commits. This pr migrates to it which fix many issues in the old implementation.
2. remove some wrappers in ly module because they are not necessary in the new implementation
3. tested by the nixos test (only x11)
4. rebase on master

The above issues on pam and wayland can be tested again with the new implementation. They may be fixed now?
