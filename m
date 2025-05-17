From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update-source-version: escape ampersand in new url
Date: Sat, 17 May 2025 11:17:47 +0000
Message-ID: <407260.r2848245677@nixpkgs.nixlore.dev>
In-Reply-To: <407260@nixpkgs.nixlore.dev>
References: <407260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407260#pullrequestreview-2848245677
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with

```shell
update-source-version viber "" "" --ignore-same-version 'https://example.org:443/index.html?tdex&foo%5Bv%5D=(v)+trc'
update-source-version viber "" "" --ignore-same-version 'https://example.org:443/?tdex&foo%5Bv%5D=(v)+trc'
```

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
