From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.premailer: drop nose dependency
Date: Sun, 22 Sep 2024 21:32:40 +0000
Message-ID: <330702.c2366972875@nixpkgs.nixlore.dev>
In-Reply-To: <330702@nixpkgs.nixlore.dev>
References: <330702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330702#issuecomment-2366972875
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests don’t pass even on Python 3.11:
```
E           AssertionError: '<img src="{{ data | default: \'Test & <code>\' }}">' != '<img src="{{%20data%20|%20default:%20\'Test%20&amp;%20&lt;code&gt;\'%20}}">'
```
