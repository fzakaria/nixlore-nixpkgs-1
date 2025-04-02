From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krep: init at 0.3.4
Date: Wed, 02 Apr 2025 21:36:34 +0000
Message-ID: <392965.c2773795433@nixpkgs.nixlore.dev>
In-Reply-To: <392965@nixpkgs.nixlore.dev>
References: <392965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392965#issuecomment-2773795433
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still looks buggy, e.g.

```
$ seq 1 10000 > /tmp/x && krep '11' /tmp/x | head -n20
Warning: Line printing forces single-threaded mode (-t ignored).
/tmp/x:11
/tmp/x:110
/tmp/x:111
112
113
114
115
116
117
118
119
120
121
122
123
124
125
126
127
128
```
