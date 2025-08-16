From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mrustc: 0.10.1 -> 0.11.2
Date: Sat, 16 Aug 2025 23:03:40 +0000
Message-ID: <375039.c3193954680@nixpkgs.nixlore.dev>
In-Reply-To: <375039@nixpkgs.nixlore.dev>
References: <375039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375039#issuecomment-3193954680
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah let me look into that once I have some time. I think the bootstrap derivation is the real important part of what's here so I want to make sure it keeps working. I was able to update the no-download patch pretty easily, hopefully the bootstrap itself will go smoothly.
