From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Wed, 05 Mar 2025 02:05:26 +0000
Message-ID: <387072.c2699551982@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-2699551982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Suggestions are often low-value (in that they do not impact the resulting derivations produced) or easily automated, like placing passthru before meta in the source code.

There are other values for a package like readability, maintainability, updateability or overrideability. Disregarding anything that doesn't produce a different result as low-value is very short sighted. Fun fact: meta or passthru don't influence the output at all but eg: meta ends up on the search page so its content is valued differently.

> Changes to code style that are not backed up with a reference to the style guide should be dismissed without being addressed.

Yes and no, more definitely no. There are nitty bits and suggestions which definitely fall under this and don't change the world but this also opens for contributors to just push through with overcomplicated code which technically works but can be done way less complex or with less code or easier to understand for all other contributors to just be dismissed which would be very bad for the overall codebase. There needs to be a clause with exceptions for common sense. For example I don't know if it is written down anywhere that you should be using the available helpers we have in nixpkgs but it is common sense to use them to make produce less and easier to understand code.

> Style changes that are not written down should be ignored.

Same as my last comment basically. You cannot write 100%, there will always be exceptions and such must be reflected to not get caught in the stone mills of bureaucracy.

> Encoding lints in CI

Always but if we take me for example: I do not have the skill set to write such a linter with anything but awk, sed and grep.

> There will always be review comments which cannot be backed up by a reference to a style guide. 

Like I already said, this must be reflected in the rules and in your above text, otherwise it easily becomes a big leverage to be an unpleasant contributor for any reviewer.
