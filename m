From: "ericoporto" <ericoporto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adventure-games-studio: init at 3.6.1.23
Date: Wed, 10 Apr 2024 22:35:14 +0000
Message-ID: <303177.c2048547305@nixpkgs.nixlore.dev>
In-Reply-To: <303177@nixpkgs.nixlore.dev>
References: <303177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303177#issuecomment-2048547305
X-GitHub-Login: ericoporto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://repology.org/project/adventuregamestudio/versions

There are other packages named AGS in other repositories already, so if you want to do that it's fine, and they will have to be forever ags3 as it's the one that can run the biggest range of games. We will keep maintaining ags3 I believe, it's just that now that ScummVm also includes the AGS engine we can direct focus to advance the ags4 branch, which removes the backwards compatibility with the older versions so we can do more improvements for the developers using the engine to make games - fixing also some long historical inconsistencies or issues. So I believe both versions will coexist it's just that at some point soon development will be more focused in ags4.

So in this sense, it does also make sense to have it named directly in the package like the situation was with python2 and python3 packages.

We are more community made and less organized, so I don't think I have more than this to say at this time.
