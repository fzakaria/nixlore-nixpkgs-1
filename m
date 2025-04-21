From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyuga: init at 1.0.0
Date: Mon, 21 Apr 2025 14:10:24 +0000
Message-ID: <367448.c2818486590@nixpkgs.nixlore.dev>
In-Reply-To: <367448@nixpkgs.nixlore.dev>
References: <367448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367448#issuecomment-2818486590
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg is failing with:
```
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for hyuga-1.0.0-py3-none-any.whl
  - hyrule<0.8,>=0.7 not satisfied by version 0.8.0
  - toolz<0.13.0,>=0.12.0 not satisfied by version 1.0.0
``
