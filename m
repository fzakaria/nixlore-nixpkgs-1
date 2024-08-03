From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jadx: 1.4.7 -> 1.5.0
Date: Sat, 03 Aug 2024 19:14:37 +0000
Message-ID: <331397.c2267107335@nixpkgs.nixlore.dev>
In-Reply-To: <331397@nixpkgs.nixlore.dev>
References: <331397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331397#issuecomment-2267107335
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilytrau the fix is not to use launch4j, i.e. to build the jar rather than the binary and exclude the launch4j tasks that create the binary
