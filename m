From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] choose-gui: init 1.3.1
Date: Wed, 26 Jun 2024 10:51:17 +0000
Message-ID: <288931.c2191399479@nixpkgs.nixlore.dev>
In-Reply-To: <288931@nixpkgs.nixlore.dev>
References: <288931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288931#issuecomment-2191399479
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > choose-gui commit message body is missing
> 
> I'm not sure I'm following. Can you provide me an example of how this looks in another package for me to replicate?

Git commits have a title and a body. You just have to add to the body of commit message the line:

> Release: https://github.com/chipsenkbeil/choose/releases/tag/1.3.1

Try:

> git rebase -i HEAD~2

Alter from `pick` to `reword` the commit you want to edit the message, save+exit editor, this will re-open editor for editing the commit message.
The title of commit message is already right. You just have to paste the missing line to the next line, which is the 'body' of commit message.
