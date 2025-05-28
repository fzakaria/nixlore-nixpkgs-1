From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] runitor: 1.3.0 -> 1.4.0
Date: Wed, 28 May 2025 14:43:24 +0000
Message-ID: <411562.c2916613285@nixpkgs.nixlore.dev>
In-Reply-To: <411562@nixpkgs.nixlore.dev>
References: <411562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411562#issuecomment-2916613285
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build on linux fails:

```
       > Running phase: buildPhase
       > go: errors parsing go.mod:
       > go.mod:7: unknown directive: tool
```
