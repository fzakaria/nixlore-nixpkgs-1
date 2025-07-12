From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR-based workflow for periodic merges
Date: Sat, 12 Jul 2025 08:05:48 +0000
Message-ID: <424345.c3064917752@nixpkgs.nixlore.dev>
In-Reply-To: <424345@nixpkgs.nixlore.dev>
References: <424345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424345#issuecomment-3064917752
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was kind of hoping that the diff‐printing bot would also serve the “showing the conflict” purpose.

Crazy idea, way in the future, **iff** we can make both the diff-printing and the showing the conflicts work nicely: We could try to use [mergigraf](https://codeberg.org/mergiraf/mergiraf) as a merge driver to resolve some conflicts automatically - of course only with manually double checking the result. It could potentially save manually pushing to branches when the merge conflict was only about a change of formatting.
