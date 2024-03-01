From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: stop running strip-preserve-atime.test
Date: Fri, 01 Mar 2024 05:03:32 +0000
Message-ID: <292379.c1972514678@nixpkgs.nixlore.dev>
In-Reply-To: <292379@nixpkgs.nixlore.dev>
References: <292379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292379#issuecomment-1972514678
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [This might be a leap year's day bug, or it might be something else](https://gist.github.com/GrahamcOfBorg/06332e8d2617ebc7d7a4f286370a1d6c).

see https://github.com/NixOS/nixpkgs/pull/292480
tzdata started failing when built after Thu Feb 29 18:00:00 UTC 2024
