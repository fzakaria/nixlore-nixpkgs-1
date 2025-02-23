From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gost: 2.11.5-unstable-2024-02-02 -> 2.12.0
Date: Sun, 23 Feb 2025 14:56:07 +0000
Message-ID: <384131.c2676908931@nixpkgs.nixlore.dev>
In-Reply-To: <384131@nixpkgs.nixlore.dev>
References: <384131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384131#issuecomment-2676908931
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test is failing on darwin, try setting ` __darwinAllowLocalNetworking = true;`
