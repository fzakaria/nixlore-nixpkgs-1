From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: Increase default heap size to 3GB.
Date: Fri, 22 Mar 2024 21:06:23 +0000
Message-ID: <298034.c2015918514@nixpkgs.nixlore.dev>
In-Reply-To: <298034@nixpkgs.nixlore.dev>
References: <298034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298034#issuecomment-2015918514
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After taking all views into account, I believe that the best move is to close the PR. Thanks.

Thanks for your PR though, and maybe it helps to know I constantly run into the 1GiB heap limit as well. Allowing for controlling the heap size through a setup hook has been on my todo list for ages so I completely empathize.

If you manage to convince upstream SBCL to change the default you have my +1.
