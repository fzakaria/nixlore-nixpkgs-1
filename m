From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] glibc: 2.38-27 -> 2.38-44
Date: Wed, 31 Jan 2024 18:04:59 +0000
Message-ID: <285308.c1919636053@nixpkgs.nixlore.dev>
In-Reply-To: <285308@nixpkgs.nixlore.dev>
References: <285308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285308#issuecomment-1919636053
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The automatic merge job doesn't address the use case of giving users an opportunity to rebuild their systems to fix the CVE without worrying about unrelated staging changes. If the staging maintainers insist that this PR be based off of staging, then just close the PR and open a new one, I'm going to keep this branch as-is so that there's a straightforward path for patching this issue with minimal churn.
