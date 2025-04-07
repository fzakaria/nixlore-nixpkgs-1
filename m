From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add `nostrictaliasing` hardening flag support
Date: Mon, 07 Apr 2025 18:57:56 +0000
Message-ID: <396541.c2784276797@nixpkgs.nixlore.dev>
In-Reply-To: <396541@nixpkgs.nixlore.dev>
References: <396541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396541#issuecomment-2784276797
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any CVEs attributed to aliasing rules violations? Linux disables strict aliasing because it broke when GCC introduced support, and Linus feels the C aliasing rules are garbage. That’s why I take issue with citing Linux as an example for using `-fno-strict-aliasing`. It is (or was) broken, and fixing it was a political issue not a technical one.

This feels like a conversation you should be having with openssf rather than me.
