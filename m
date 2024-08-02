From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: remove shadow dependency
Date: Fri, 02 Aug 2024 15:06:54 +0000
Message-ID: <317786.c2265608736@nixpkgs.nixlore.dev>
In-Reply-To: <317786@nixpkgs.nixlore.dev>
References: <317786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317786#issuecomment-2265608736
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve removed the need for dummy package by converting relevant AC_MSG_ERROR to AC_MSG_WARN in configure.ac (see https://github.com/NixOS/nixpkgs/pull/317786#discussion_r1701963935). As pointed out in https://github.com/NixOS/nixpkgs/pull/317786#discussion_r1696021955, this is already a warning instead of an error at install phase, so it shouldn’t be an error at configure phase.
