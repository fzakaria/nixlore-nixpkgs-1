From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 10.0.1 -> 10.0.2
Date: Fri, 21 Mar 2025 13:35:48 +0000
Message-ID: <391862.c2743387648@nixpkgs.nixlore.dev>
In-Reply-To: <391862@nixpkgs.nixlore.dev>
References: <391862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391862#issuecomment-2743387648
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > 2025/03/21 13:29:43 ...migrations/common.go:18:WarnAndNotice() [W] PR #3 in <GitlabDownloader http://127.0.0.1:42967 [6590996]/archbuild> has invalid HeadRef: cgtx:review
       > --- FAIL: TestURLAllowedSSH (0.02s)
       >     --- FAIL: TestURLAllowedSSH/Pushmirror_URL (0.00s)
       >         migrate_test.go:128:
       >                Error Trace:    /build/source/services/migrations/migrate_test.go:128
       >                Error:          Received unexpected error:
       >                                migration/cloning from 'git.gay' is not allowed.
       >                Test:           TestURLAllowedSSH/Pushmirror_URL
       > FAIL
       > FAIL   code.gitea.io/gitea/services/migrations 0.758s
       > FAIL
```
looking into why this test fails
