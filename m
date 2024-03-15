From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: 2.7.18.7 -> 2.7.18.8
Date: Fri, 15 Mar 2024 10:42:25 +0000
Message-ID: <295562.c1999387325@nixpkgs.nixlore.dev>
In-Reply-To: <295562@nixpkgs.nixlore.dev>
References: <295562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295562#issuecomment-1999387325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pip fails to build because we have no hashlib because of 

```
Warning - no suitable openssl found for hashlib - omitting..
```
