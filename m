From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Mon, 16 Sep 2024 16:09:00 +0000
Message-ID: <341598.c2353343825@nixpkgs.nixlore.dev>
In-Reply-To: <341598@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#issuecomment-2353343825
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a solution in mind for this case?

I'd need an example to give a useful advice, but I think just removing the offending options should fix the issue. It would still allow to set the options, but they won't be type-checked. On the other hand, you won't need to update the module when they change upstream. The nuclear solution would be to only leave `freeformType = settingsFormat.type;` in the submodule type
