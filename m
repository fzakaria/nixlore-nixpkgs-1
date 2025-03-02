From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcomix: init at 3.11.0
Date: Sun, 02 Mar 2025 11:36:50 +0000
Message-ID: <361354.c2692689464@nixpkgs.nixlore.dev>
In-Reply-To: <361354@nixpkgs.nixlore.dev>
References: <361354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361354#issuecomment-2692689464
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails with
```
Checking runtime dependencies for webcomix-3.11.0-py3-none-any.whl
 - scrapy-splash<0.10.0,>=0.9.0 not satisfied by version 0.11.1
```
