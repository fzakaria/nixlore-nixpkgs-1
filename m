From: "perstarkse" <perstarkse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epy: add dependency removed from python stdlib
Date: Wed, 25 Jun 2025 08:23:54 +0000
Message-ID: <419693.r2957154341@nixpkgs.nixlore.dev>
In-Reply-To: <419693@nixpkgs.nixlore.dev>
References: <419693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419693#pullrequestreview-2957154341
X-GitHub-Login: perstarkse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
--------- Report for 'x86_64-linux' ---------
2 packages built:
epy epy.dist
```

Looks good. Considering its a runtime dependency missing, adding to "dependencies" seems [correct](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#handling-dependencies-handling-dependencies)

Reviewed-by: perstarkse <perstarkse@users.noreply.github.com>
