From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Add commit conventions for reverts
Date: Sun, 06 Jul 2025 19:26:59 +0000
Message-ID: <422793.c3042354067@nixpkgs.nixlore.dev>
In-Reply-To: <422793@nixpkgs.nixlore.dev>
References: <422793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422793#issuecomment-3042354067
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I really revert that much? :)

I think it was 10 for you. @K900 was leading with 25 this year ;)

> The text looks fine to me.

I think my main questions are:
- Should we *require* commit references in reverts to the exact commit they are reverting? GitHub UI revert **don't** do this, but `git revert` on the command line does it.
- Should we *require* explanation for the revert in the commit message? GitHub UI reverts doesn't provide one and the explanation would need to be added either via manual push or \*cough\*... squash merge. If we force `git revert` anyway it's easy.
- Once we have hashes, how much value would there be in a CI job similar to the check-cherry-picks job to confirm the contents of the revert automatically?
