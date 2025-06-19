From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] modules: Add `_prefix` module argument, improve error, add docs
Date: Thu, 19 Jun 2025 17:39:16 +0000
Message-ID: <398839.c2988784605@nixpkgs.nixlore.dev>
In-Reply-To: <398839@nixpkgs.nixlore.dev>
References: <398839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398839#issuecomment-2988784605
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!
`_prefix` itself wasn't my main goal here, and I do still believe the `attrsWith { type = name: submodule { foo = name; }; }` is a better idea than parsing `_prefix`. 
That's also why it's not `_reversedPrefix` in this PR; something we could have done to make parsing easier, providing basically De Bruijn indices, which are constant.
