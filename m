From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.easee: init at 0.9.67
Date: Mon, 23 Dec 2024 15:27:57 +0000
Message-ID: <367381.c2559902573@nixpkgs.nixlore.dev>
In-Reply-To: <367381@nixpkgs.nixlore.dev>
References: <367381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367381#issuecomment-2559902573
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I need to figure out a way to update the initial comment instead of spawning more comments. BTW the first comment is made by a action with a JavaScript interface and the others are done using nixpkgs-review itself.
> 
> Gathering each instance of a lint into a single paragraph is a lot less daunting and noisy for the PR author. If possible you could also configure the linter to only report lint errors introduced by the PR, and not have it report all pre-existing lint errors which is likely outside of the scope of the PR anyway.

I changed that. Now it has the comment that says stuff have started so one can take a look on how it's running and another comment with all the nixpkgs-review reports joined in one message. The gory details are in the artifacts and the workflow summaties. Ill trigger a run to show it.
