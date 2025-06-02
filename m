From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] korrect: init at 0.1.3
Date: Mon, 02 Jun 2025 06:31:27 +0000
Message-ID: <403417.c2929022088@nixpkgs.nixlore.dev>
In-Reply-To: <403417@nixpkgs.nixlore.dev>
References: <403417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403417#issuecomment-2929022088
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I the only one who finds it funny that `tig`, which is `git` reversed, has a problem with unicode direction changing? :D

> If this is causing just trouble for you

For the record, `lazygit` that I am using, also has trouble displaying this correctly. Although it doesn't break the layout for me, just yet.

> But this has already shown me many bugs in open source programs, so I would like to continue using it.

While I think it's really smart to use it yourself that way, I don't think it's acceptable to **push this onto others as well**. This reversal literally serves no purpose other than trying to break stuff and in a project of the scale of nixpkgs, you can be sure that quite a few people's tools will have trouble with that.

I suggest you use a git config override for the nixpkgs repo, to use a simpler name with less unicode magic. You can still use this in your other git repos..
