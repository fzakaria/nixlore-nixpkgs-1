From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkBinaryCache: improve performance by processing items in parallel
Date: Wed, 22 Jan 2025 03:59:33 +0000
Message-ID: <371082.c2606236783@nixpkgs.nixlore.dev>
In-Reply-To: <371082@nixpkgs.nixlore.dev>
References: <371082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371082#issuecomment-2606236783
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks very much for the review @philiptaron!

I had missed the possibility of silent erroring, so adding `check=True` was a great catch.

A few of the comments I pushed back against in the name of simplicity/conciseness. Let me know what you think!
