From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: manage the "by: package-maintainer" label
Date: Fri, 16 May 2025 06:46:41 +0000
Message-ID: <407465.r2845661978@nixpkgs.nixlore.dev>
In-Reply-To: <407465@nixpkgs.nixlore.dev>
References: <407465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407465#pullrequestreview-2845661978
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the intent / meaning of this label? Aka, what I mean is:
- Should this label be set when **all** of the touched packages in this PR are maintained by the author?
- Or should this be set when **any** of them is?

I imagine somebody touching 20 packages, where one of them is maintained by them. Would we have set this label before or would it be misleading?
