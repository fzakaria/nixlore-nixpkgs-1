From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustus: 1.0.0 -> 1.2.0
Date: Sat, 22 Feb 2025 19:46:52 +0000
Message-ID: <382941.c2676368658@nixpkgs.nixlore.dev>
In-Reply-To: <382941@nixpkgs.nixlore.dev>
References: <382941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382941#issuecomment-2676368658
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how the tests pass in linux.

Could be a localhost mock server, try `__darwinAllowLocalNetworking = true;`
