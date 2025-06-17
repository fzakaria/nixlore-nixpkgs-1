From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 16:25:57 +0000
Message-ID: <417512.c2981024585@nixpkgs.nixlore.dev>
In-Reply-To: <417512@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#issuecomment-2981024585
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If using the Search API, we should be aware of this [recent changelog](https://github.blog/changelog/2025-03-06-github-issues-projects-api-support-for-issues-advanced-search-and-more/#clock1-timeline-events-for-issue-types).

TL;DR issue/pr search is transitioning to "advanced" search syntax; IIUC this means support for `"AND"`, `"OR"` keywords. Right now this can be enabled using `advanced_search=true` in REST requests or `type: ISSUE_ADVANCED` in graphql.

But as of the 4th of September, these will be removed and advanced search becomes the default behaviour. IIUC there is no transition period where the default behaviour changes _before_ the explicit parameters get deprecated and removed...
