From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oama: wrap binary with libsecret and gpg optionally
Date: Fri, 25 Apr 2025 09:57:58 +0000
Message-ID: <401420.c2829957314@nixpkgs.nixlore.dev>
In-Reply-To: <401420@nixpkgs.nixlore.dev>
References: <401420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401420#issuecomment-2829957314
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it perhaps make sense to enable these dependencies through 
> package options?

That sounds like good idea, but shouldn't we then at least make the 
libsecret dependency true by default?
