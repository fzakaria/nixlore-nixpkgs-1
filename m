From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainer-list: make `github`, `githubId` mandatory fields
Date: Wed, 13 Dec 2023 08:00:26 +0000
Message-ID: <273220.c1853431458@nixpkgs.nixlore.dev>
In-Reply-To: <273220@nixpkgs.nixlore.dev>
References: <273220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273220#issuecomment-1853431458
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Several policies say that when a pull request or issue concerns a package (these get open on github.com), we should @mention the meta.maintainers of the package.
> 
> Are we talking policy or reality?
> 
> Because in reality, it is customary to rely on OfBorg doing review-requests, which however fails if there are too many maintainers concerned and also for maintainers who have not accepted the invitation to NixOS org.

For PRs yes. For issue reports, the template states you should notify maintainers, which might be interpreted as implying it should be done using a Github `@mention`. For these cases, it would be useful to implement a command like `@0fborg ping-maint` which looks up the records and notifies the maintainers over whatever contact details they chose to enter.
