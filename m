From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/roundcube: adjust maxAttachmentSize, clarify documentation
Date: Sat, 06 Jul 2024 16:18:01 +0000
Message-ID: <324617.c2211810369@nixpkgs.nixlore.dev>
In-Reply-To: <324617@nixpkgs.nixlore.dev>
References: <324617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324617#issuecomment-2211810369
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changing a number from 30% to 37% is arguably not a "significant change" and didn't necessarily warrant a release note entry - it's just a bug-fix.

I disagree: it's a silent behavioral change and one might argue that it's a little weird that the setting gets mutated that way. For new users, there's the option's description, but for existing deployments we should IMHO inform their maintainers about this change.

> When submitting other's work remember to set author and co-author as appropriate in the commit metadata.

Apologies, I missed that as well this time!
