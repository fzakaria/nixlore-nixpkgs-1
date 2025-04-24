From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.uiprotect: 7.5.2 -> 7.5.4
Date: Thu, 24 Apr 2025 04:00:44 +0000
Message-ID: <399788.c2826303278@nixpkgs.nixlore.dev>
In-Reply-To: <399788@nixpkgs.nixlore.dev>
References: <399788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399788#issuecomment-2826303278
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for aiocron-2.1-py3-none-any.whl
       >   - cronsim not installed
```
adding cronsim seems like any easy enough fix? hopefull that is all this will need.
