From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-language-server: disable tests on darwin
Date: Fri, 11 Oct 2024 10:19:59 +0000
Message-ID: <347769.c2407102277@nixpkgs.nixlore.dev>
In-Reply-To: <347769@nixpkgs.nixlore.dev>
References: <347769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347769#issuecomment-2407102277
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just using remote builders to ssh build from a different machine. I tested with personal laptop and the darwin community builder.

Probably I'm misunderstanding ssh building, but when you start a review on your darwin machine, it builds fine. However starting a review on your linux machine that ssh-es into your darwin machine, the build fails.
