From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etebase-server: 0.13.1 -> 0.14.2
Date: Fri, 23 Aug 2024 08:15:23 +0000
Message-ID: <318528.c2306547546@nixpkgs.nixlore.dev>
In-Reply-To: <318528@nixpkgs.nixlore.dev>
References: <318528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318528#issuecomment-2306547546
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Automated update failed because we need to remove the overridden python interpreter with pydantic_1 for it. Done in https://github.com/NixOS/nixpkgs/pull/336721
