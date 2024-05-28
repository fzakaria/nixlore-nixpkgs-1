From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Tue, 28 May 2024 15:17:18 +0000
Message-ID: <294504.c2135494742@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2135494742
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If somebody could shed some light on the decision of not updating postgresql to v16, yet, that would be great. We could also just use the same code I wrote for the libpq alias, which always takes the latest major version automatically, and use it for the postgresql alias to have it up2date all the time. This would already solve the problem of "providing the latest libpq to all client apps".

Not aware of any policy. Given how painful the postgresql 15 fallout was right before 23.11 I want to see this a few months before a new NixOS release will be cut (as in, now may be a good time for instance).

> I have not, because I don't have access to a darwin machine. So I'd need help from someone who has.

You could ask here: https://github.com/nix-community/infra/blob/master/docs/community-builder.md

I'd vouch for you because I'm very grateful for the work you've been doing here so far!
Otherwise, I may give it a try soonish.
