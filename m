From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Azure CDN from Edgio retirement
Date: Tue, 24 Dec 2024 17:37:48 +0000
Message-ID: <367973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367973
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Tracking description

The Azure CDN from edg.io is being retired due to bankruptcy. See [Azure CDN from Edgio retirement FAQ][1] for more information.

It looks like the following packages have a dependency on `*.azureedge.net` domains:

- playwright
- dotnet
- azure-static-sites-client

#### Reference Issue(s)/PR(s)

Related:
- https://github.com/dotnet/core/issues/9671

### Follow-up issues/notes

#### Additional context
Add any other context about the problem here.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

[1]: https://learn.microsoft.com/en-us/azure/cdn/edgio-retirement-faq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367973
