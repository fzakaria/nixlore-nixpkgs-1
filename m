From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Required status checks and merge queues
Date: Wed, 10 Sep 2025 19:03:24 +0000
Message-ID: <424273.c3276177867@nixpkgs.nixlore.dev>
In-Reply-To: <424273@nixpkgs.nixlore.dev>
References: <424273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424273#issuecomment-3276177867
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd kindly ask not to remove people from commit access until this rule is clearly communicated and gradually enforced.

Just to be clear here: This issue and all the work the CI team did towards required status checks and merge queues did *not* introduce any new rules. The rule "do not merge with failing CI" has existed for much longer. The changes we introduced just *enforce* this rule - this actually *protects* committers.
