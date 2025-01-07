From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: allow specifying `executableName` explicitly
Date: Tue, 07 Jan 2025 12:36:03 +0000
Message-ID: <371770.c2575178165@nixpkgs.nixlore.dev>
In-Reply-To: <371770@nixpkgs.nixlore.dev>
References: <371770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371770#issuecomment-2575178165
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: pypy 3.9 has been removed, use pypy 3.10 instead

CI failure seems unrelated

https://github.com/NixOS/nixpkgs/actions/runs/12651514173/job/35252259343?pr=371770

Underlying issue fixed in https://github.com/NixOS/nixpkgs/pull/371791, I guess the CI workflow needs to wait for that to trickle down to whatever nixpkgs lock it uses?
