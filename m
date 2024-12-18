From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 5.1.4 -> 5.1.5
Date: Wed, 18 Dec 2024 18:18:01 +0000
Message-ID: <365684.c2551985101@nixpkgs.nixlore.dev>
In-Reply-To: <365684@nixpkgs.nixlore.dev>
References: <365684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365684#issuecomment-2551985101
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For whatever reason mariadb is unable to start :/

any success resolving that?

> The following vulnerabilities remain:

since we're vendoring those dependencies into `redmine` it sounds like we should add the following to `meta`:

```
knownVulnerabilities = [ "CVE-2024-54133" "GHSA-r95h-9x8f-r3f7" ];
```
