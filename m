From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: use .finalPackage for ease of overriding
Date: Fri, 26 Jul 2024 08:07:06 +0000
Message-ID: <329662.c2252200869@nixpkgs.nixlore.dev>
In-Reply-To: <329662@nixpkgs.nixlore.dev>
References: <329662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329662#issuecomment-2252200869
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>What do you mean by making the PR a de-facto fork?

This PR significantly improves build times and fixes some platform support issues we’ve had before (i.e. being unable to compile between platforms with different bitness), so I assume that some people might rely on it.
