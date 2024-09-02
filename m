From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookstack: 24.05.2 -> 24.05.4
Date: Mon, 02 Sep 2024 12:05:33 +0000
Message-ID: <338990.c2324593804@nixpkgs.nixlore.dev>
In-Reply-To: <338990@nixpkgs.nixlore.dev>
References: <338990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338990#issuecomment-2324593804
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog since 24.05.2: https://github.com/BookStackApp/BookStack/compare/v24.05.2...v24.05.4
changelog for 24.05.4: https://github.com/BookStackApp/BookStack/releases/tag/v24.05.4
```
Security Release

    [Update Instructions](https://www.bookstackapp.com/docs/admin/updates)
    [Update details on blog](https://www.bookstackapp.com/blog/bookstack-release-v24-05-4/)

BookStack v24.05.4 has been released.

This is a security release to address issues found in LDAP group syncing, where in certain scenarios a user could be matched to extra roles incorrectly, and an issue with content visibility in "book-show" API responses which would not have permissions applied properly.

Upgrade is strongly advised for instances where LDAP authentication is used with group syncing, or where the REST API is used to fetch contents of books ("books-read" endpoint).

Thanks to Linus Nagel and their team at WorkSimple GmbH for reporting this API vulnerability.
Full List of Changes

    Updated API docs with consistent parameter types. (https://github.com/BookStackApp/BookStack/issues/5183)
    Updated default content iframe embed max-width to align with other content types. (https://github.com/BookStackApp/BookStack/issues/5130)
    Updated LDAP group sync to query via full DN.
    Updated translations with latest Crowdin changes. (https://github.com/BookStackApp/BookStack/pull/5118)
    Fixed books read API response not applying visibility control to chapter contents.
    Fixed API docs users response showing extra property. (https://github.com/BookStackApp/BookStack/issues/5178)
    Fixed database error thrown when using out dev docker setup. (https://github.com/BookStackApp/BookStack/issues/5124)
    Fixed RTL display issues with tasklist checkboxes. (https://github.com/BookStackApp/BookStack/issues/5134)

```
