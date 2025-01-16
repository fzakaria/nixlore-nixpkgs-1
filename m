From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: typst: datetime.today() always return 1980-01-01
Date: Thu, 16 Jan 2025 07:20:51 +0000
Message-ID: <374125.c2594703984@nixpkgs.nixlore.dev>
In-Reply-To: <374125@nixpkgs.nixlore.dev>
References: <374125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374125#issuecomment-2594703984
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> P.S. I'm really unhappy that this is (at least) the 4th repository (out of 4 where I had this situation) where the maintainers are not aware of this and adding the "feel free" (_if_ knowing that this is not possible) feels even more sad/not nice toward the issue/PR author. I don't know how, but this situation should be improved. I guess this should be documented in the contributing and/or code of conduct files (in as many repositories as possible).
> P.P.S. I'm not aware if there is an option that allows the author to re-open the thing that was closed by maintainers, but so far I don't think this option exists.

These last months, I encounter these kinds of messages where I believe I do the right thing, and it comes back in my face at full speed. Quite annoying sometimes.

Ouch.

First, I never said I was not aware, I was even among the person who was in favour of this behaviour which make sense to me. Depending on the way Typst is used why Nix, it can have different behaviours. For example, if it is used in a `nix shell`, then the date will be reset. However, when run with `nix run nixpkgs#typst -- compile main.typ`, it is possible that this behaviour doesn't exist.

Regarding the issue re-opening functionality, I'm not certain if authors can reopen issues closed by maintainers. However, if that's not an option, you're always welcome to create a new issue if needed. I apologize if closing the issue caused frustration, understand that it certainly wasn't my intention. I hope you can understand that this decision was made to align with the maintainers' workflow.

Lastly, the original PR author has yet to provide feedback on the proposed solution. To ensure fairness and avoid unnecessary bias, I've decided to reopen the issue and leave it to the original author to close it if they feel it's resolved.
