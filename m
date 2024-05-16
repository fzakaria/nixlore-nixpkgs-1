From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: fix assertion to actually execute, by moving it outside of mkIf.
Date: Thu, 16 May 2024 13:48:43 +0000
Message-ID: <312210.c2115301934@nixpkgs.nixlore.dev>
In-Reply-To: <312210@nixpkgs.nixlore.dev>
References: <312210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312210#issuecomment-2115301934
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this question came up during the PR review that introduced the assertion: https://github.com/NixOS/nixpkgs/pull/262133/files/f12eabdcbe642884b37cb5d20dbf781f998061f7#r1415492863
