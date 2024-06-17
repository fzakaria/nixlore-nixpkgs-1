From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dae: add missing subcommand `trace`
Date: Mon, 17 Jun 2024 12:58:44 +0000
Message-ID: <320321.c2173335947@nixpkgs.nixlore.dev>
In-Reply-To: <320321@nixpkgs.nixlore.dev>
References: <320321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320321#issuecomment-2173335947
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This dosen't correctly apply `ldflags` to the `go build`

Yeah, the `ldflags` is now actually redundant. I've removed it.
