From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "redmine: Move optional gems to Gemfile.local"
Date: Fri, 11 Jul 2025 09:40:01 +0000
Message-ID: <424140.c3061538347@nixpkgs.nixlore.dev>
In-Reply-To: <424140@nixpkgs.nixlore.dev>
References: <424140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424140#issuecomment-3061538347
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please add to the commit message why the revert is needed.

```
This change worked at the time when it was committed, but for some
unknown reason Redmine started crashing a few weeks after. So revert it.
```
