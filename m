From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python312Packages.]lightgbm: 4.5.0 -> 4.6.0
Date: Sun, 02 Mar 2025 16:49:41 +0000
Message-ID: <385918.c2692812506@nixpkgs.nixlore.dev>
In-Reply-To: <385918@nixpkgs.nixlore.dev>
References: <385918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385918#issuecomment-2692812506
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python package fails with:
```
error: cannot convert ‘unsigned int [5]’ to ‘unsigned char (&)[20]’
```
