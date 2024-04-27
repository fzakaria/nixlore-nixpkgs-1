From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] movim: include authentication patch & remove parallel dependency
Date: Sat, 27 Apr 2024 07:49:25 +0000
Message-ID: <307130.c2080404949@nixpkgs.nixlore.dev>
In-Reply-To: <307130@nixpkgs.nixlore.dev>
References: <307130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307130#issuecomment-2080404949
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By 20 files, I meant 20 for script, 20 for styles, & several more for SVGs

The problem is that your code doesn't wait for these processes to finish at all and it also doesn't check for errors.
