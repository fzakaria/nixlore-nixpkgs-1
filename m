From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: split into two sections
Date: Wed, 16 Jul 2025 15:37:09 +0000
Message-ID: <425516.c3079184819@nixpkgs.nixlore.dev>
In-Reply-To: <425516@nixpkgs.nixlore.dev>
References: <425516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425516#issuecomment-3079184819
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This boils down to "the template is too long and I would like to focus some parts more".

Your answer is: Let's add more stuff to it, so that what you consider more important is more visible.

But I say: If there's other stuff that is not as important, let's remove that instead. This also creates focus.

I absolutely understand your frustration about bikeshedding things to death. But what happens here is exactly what happens all the time, in the contribution docs, everywhere: To make everyone happy, these docs tend to be written in a way that tries to include as many different scenarios, viewpoints, considerations etc. - then filled with a few more relativizations like "most of the time", "sometimes", "not always"... and we end up with something that makes every bikeshedder a bit happy so that they are OK with it - but leaves those who actually have to read it behind. It just ends up being way too long!

I mean.. just consider a very basic visual thing. This is how it looks like when creating a PR:

https://github.com/user-attachments/assets/e1d263c1-8c18-442b-882c-f518b36bc410

Many authors just don't even bother to scroll down. They won't even be able to tell that you re-ordered some things there. They wouldn't care. There are sooo many PRs where no boxes are checked, no text is written, nothing.

Imho, before we can add new stuff, we really need to cut down on the existing things. No worries, I'm not just complaining, I am currently preparing a PR to remove as much stuff as possible - I want this to progress, too.
