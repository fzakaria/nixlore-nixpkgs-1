From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cherry-picks check is generally incorrect
Date: Fri, 05 Jul 2024 21:10:24 +0000
Message-ID: <324889.c2211416300@nixpkgs.nixlore.dev>
In-Reply-To: <324889@nixpkgs.nixlore.dev>
References: <324889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324889#issuecomment-2211416300
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See the message in the failure:

I did, and it's just spam if every manual backport is going to fail. And then it becomes a question of security if everything is raising the alarm, then people will even start ignoring CI errors.

We should not be introducing errors that people have to ignore.

Like I said above, the check is fundamentally broken, and should not use git.

CC @NixOS/security
