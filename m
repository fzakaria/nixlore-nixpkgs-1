From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: replace pythonImportCheck(s) with pythonImportsCheck
Date: Mon, 09 Sep 2024 19:01:56 +0000
Message-ID: <340818.c2338868628@nixpkgs.nixlore.dev>
In-Reply-To: <340818@nixpkgs.nixlore.dev>
References: <340818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340818#issuecomment-2338868628
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the vllm issue should be fixed by https://github.com/NixOS/nixpkgs/pull/340321 I guess, but it seems to require a pytorch rebuild to check that, so I'm not going to do that right now.
