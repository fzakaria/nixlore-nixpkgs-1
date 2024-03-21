From: "vetsasai" <vetsasai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: black (python) is broken due to missing grammars
Date: Thu, 21 Mar 2024 14:05:25 +0000
Message-ID: <288380.c2012391903@nixpkgs.nixlore.dev>
In-Reply-To: <288380@nixpkgs.nixlore.dev>
References: <288380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288380#issuecomment-2012391903
X-GitHub-Login: vetsasai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@genevieve-me I am also facing this issue but very randomly it come and goes. I cant troubleshoot it. 
Your solution of `rm -r ~/.cache/black/` doesnt work for me as **black** folder is not found. May I know how you arrived at this solution? So that I can also get to it, relevant to my application.

Ofc, my application is not with black but my question here is, at what point did you run the cache removal? Before you start the progam from terminal or you trigger it at different point?
