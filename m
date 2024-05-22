From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castxml: remove strict deps; unbreak darwin
Date: Wed, 22 May 2024 15:53:00 +0000
Message-ID: <311950.c2125139177@nixpkgs.nixlore.dev>
In-Reply-To: <311950@nixpkgs.nixlore.dev>
References: <311950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311950#issuecomment-2125139177
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nothing explains your first comment, @AndersonTorres,

The explanation is easy: 
Removing `strictDeps` is a clear downgrade, since it makes things worse for cross-compilation and blurs the separation of issues around `mkDerivation`.
Sorry if you don't know...

> which you seem to have made before you even read the PR and your explanation is weak at best.

1. I have read the PR.
2. Even if ex hypothesi I have not read the PR, you added not a single comment at the source code.

> when i opened the PR i wasn't blaming you for breaking darwin, even though the CI had failed, it happens. 

Why such self-contradiction?
When you closed the PR you blamed me. Did you forget?

> Your first comment was unnecessary, seemingly wrong and not informed. 

My comment was necessary, since a downgrade in experience is not a desirable outcome.
My comment was correct, since another solution is possible - as it was demonstrated later in other PRs and merges.
My comment was informed, although you put no information on the source code.

> I choose not to collaborate with jerks

Including you yourself?

>, and my other interactions with you have been less than pleasant.

Coming from someone that creates multiple accounts and destroys them after making messes and with comments like ["consider stepping down from your role as a committer if you are unable to do so"](https://github.com/NixOS/nixpkgs/pull/300313#issuecomment-2040562898), I wonder why your interactions with other people are less than pleasant...

I understood, it looks hard to be a Scar among hyaenas...

![image](https://github.com/NixOS/nixpkgs/assets/5954806/c3d77ac8-441b-465a-8379-24179d0bdf43)
