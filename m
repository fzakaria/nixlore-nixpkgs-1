From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: re-enable ssl_session_tickets
Date: Mon, 21 Oct 2024 11:36:53 +0000
Message-ID: <350018.c2426424492@nixpkgs.nixlore.dev>
In-Reply-To: <350018@nixpkgs.nixlore.dev>
References: <350018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350018#issuecomment-2426424492
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m a little nervous about the compromise to forward secrecy posed by session tickets, but if we’re tracking Mozilla’s recommendations here then it makes sense to match the update.

Equally happy to update the comment to say that we're not following Mozilla's recommendations, I don't have a horse in that race :)

> I think we should not enable HSTS out of the box since it is the kind of policy decision that is hard to revert and can cause painful availability issues. An option for it might be nice though.

Cool. I'll probably make a separate PR adding the option. (edit: #350302)
