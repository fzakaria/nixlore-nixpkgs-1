From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: add libsecret to support db password storage in keychain
Date: Fri, 13 Dec 2024 12:40:03 +0000
Message-ID: <364868.c2541369921@nixpkgs.nixlore.dev>
In-Reply-To: <364868@nixpkgs.nixlore.dev>
References: <364868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364868#issuecomment-2541369921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before

```
-- Checking for module 'libsecret-1>=0.18'
--   No package 'libsecret-1' found
```

After

```
-- Checking for module 'libsecret-1>=0.18'
--   Found libsecret-1, version 0.21.4
```
