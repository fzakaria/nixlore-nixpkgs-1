From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: infrastructure updates
Date: Tue, 03 Dec 2024 21:36:52 +0000
Message-ID: <361563.c2515600542@nixpkgs.nixlore.dev>
In-Reply-To: <361563@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563#issuecomment-2515600542
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GGG-KILLER This felt a bit off topic for your PR, so I created a draft PR.

> I usually prefer separate PRs grouped by logical change, so if something goes wrong it's easier to pinpoint the change that broke something.

I do agree, but my intention was to reduce the number of changes going into master that require rebuilding everything dotnet.  Maybe it isn't worth the effort.  I got the feeling we were getting up into 'mass rebuild' territory anyway, and if the source-built runtime/sdk get more widely used, it's going to be pretty painful.  I still try to write commits in such a way that it's all bisectable, even if that's hard to prove with `nixpkgs-review`, etc.

It would be good to discuss the pros and cons of this.  Cc: @NixOS/dotnet 

> I also am not fond of the last 2 commits which just use nixfmt to format the deps files.

I don't mind dropping commits out of here if there are objections to them.
