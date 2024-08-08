From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Thu, 08 Aug 2024 10:23:05 +0000
Message-ID: <318614.c2275474188@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#issuecomment-2275474188
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some of the code can be simplified if we require Bash ≥4.4 (2016) instead of ≥4 (2009) for stdenv (see comments).

I think this decision can be left for a separate PR

> I note that most places use the [[ syntax.

Is this blocking?

I assume that the following three were blocking:


- [x] ["`${sep}` should be quoted (see patsub_replacement...)"](https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1706183135)
- [x] ["Please add a test for & separator"](https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1706191919)
- [ ] ["I think we should be using printf -v "$varName" …"](https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1706168114)
