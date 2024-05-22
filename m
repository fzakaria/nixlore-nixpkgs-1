From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-meta: 1.18.4 -> 1.18.5
Date: Wed, 22 May 2024 13:23:20 +0000
Message-ID: <312652.c2124790231@nixpkgs.nixlore.dev>
In-Reply-To: <312652@nixpkgs.nixlore.dev>
References: <312652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312652#issuecomment-2124790231
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does this bump break clash-nyanpasu and mihomo?
> 
> Not sure why the related packages built failed, some updates require rebuilding `webkitgtk` which may cause CI runner OOM.

```
g++: fatal error: Terminated signal terminated program cc1plus
compilation terminated.
```
