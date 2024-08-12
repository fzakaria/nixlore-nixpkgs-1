From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] qt6.qtdeclarative: slightly less bad hack to make it build on Darwin again
Date: Mon, 12 Aug 2024 20:08:16 +0000
Message-ID: <334087.c2284819259@nixpkgs.nixlore.dev>
In-Reply-To: <334087@nixpkgs.nixlore.dev>
References: <334087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334087#issuecomment-2284819259
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > FWIW i was unable to reproduce on x64 darwin (big sur) building with and without the sandbox enabled.
> 
> Might be on the wrong branch? This is targeting staging-next. https://hydra.nixos.org/eval/1808219?filter=qt6.qtdeclarative&compare=1808209&full=

i did check i was on staging-next and that the cmake changes were in the tree i was using. will double check once i have access to the machine later.
