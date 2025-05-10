From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policies on large package expressions / patch files / lock files
Date: Sat, 10 May 2025 11:48:28 +0000
Message-ID: <405824.c2868775670@nixpkgs.nixlore.dev>
In-Reply-To: <405824@nixpkgs.nixlore.dev>
References: <405824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405824#issuecomment-2868775670
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Possibly a duplicate of [#327064](https://github.com/NixOS/nixpkgs/issues/327064)

It's related. That discussion focuses on technical solutions to avoid large lock files i.e. using FOD. In this issue, I would like focus here on how we deal with situations when we encounter pull requests that add large files.
