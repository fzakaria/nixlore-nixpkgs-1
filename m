From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.certipy-ad: 4.8.2 -> 5.0.2
Date: Fri, 04 Jul 2025 18:31:48 +0000
Message-ID: <409361.c3037036341@nixpkgs.nixlore.dev>
In-Reply-To: <409361@nixpkgs.nixlore.dev>
References: <409361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409361#issuecomment-3037036341
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails on all platforms with this right now:

```
       > Checking runtime dependencies for certipy_ad-5.0.2-py3-none-any.whl
       >   - ldap3~=2.9.1 not satisfied by version 2.9
```
