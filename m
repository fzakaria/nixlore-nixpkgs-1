From: "ojsef39" <ojsef39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_36: adjust hash to new tag
Date: Sat, 12 Jul 2025 12:21:14 +0000
Message-ID: <424572.c3065184478@nixpkgs.nixlore.dev>
In-Reply-To: <424572@nixpkgs.nixlore.dev>
References: <424572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424572#issuecomment-3065184478
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, v35.7.1 has been tagged with the identical hash as before, so it is working again without any changes being required.

Mhmm I still get a 404 tho, ill take another look :)

```
❯ curl https://github.com/electron/electron/releases/download/v35.7.1/electron-v35.7.1-darwin-arm64.zip -I
HTTP/2 404
date: Sat, 12 Jul 2025 12:20:27 GMT
```
