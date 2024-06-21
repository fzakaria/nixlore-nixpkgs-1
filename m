From: "noblepayne" <noblepayne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc-toolkit: 0.3.0 -> 0.4.0
Date: Fri, 21 Jun 2024 19:23:38 +0000
Message-ID: <320870.c2183328697@nixpkgs.nixlore.dev>
In-Reply-To: <320870@nixpkgs.nixlore.dev>
References: <320870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320870#issuecomment-2183328697
X-GitHub-Login: noblepayne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj Thanks for reviewing and merging this! Apologies about targeting the wrong branch. I see now that the [branch conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions) indicate this should have gone to staging due to the number of rebuilds:

> Which changes cause mass rebuilds is not formally defined. In order to help the decision, CI automatically assigns [rebuild labels](https://github.com/NixOS/nixpkgs/labels?q=rebuild) to pull requests based on the number of packages they cause rebuilds for. As a rule of thumb, if the number of rebuilds is over 500, it can be considered a mass rebuild.

and 

> Mass rebuilds to master should go to staging instead

Will be more careful next time.
