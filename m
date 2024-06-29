From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: use zig from buildPackages
Date: Sat, 29 Jun 2024 16:20:03 +0000
Message-ID: <323395.c2198250189@nixpkgs.nixlore.dev>
In-Reply-To: <323395@nixpkgs.nixlore.dev>
References: <323395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323395#issuecomment-2198250189
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pwaller Splicing doesn't help when manual override are involved, because that bypasses splicing.
