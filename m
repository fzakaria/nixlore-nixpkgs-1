From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gforth: override swig, not swig3
Date: Wed, 11 Sep 2024 21:08:03 +0000
Message-ID: <341230.c2344704599@nixpkgs.nixlore.dev>
In-Reply-To: <341230@nixpkgs.nixlore.dev>
References: <341230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341230#issuecomment-2344704599
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay actually apparently the patch to fix old LLDB versions is *really* simple: https://github.com/swig/swig/issues/2377#issuecomment-1252878976. So let’s just do that.
