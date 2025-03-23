From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redocly: 1.29.0 -> 1.34.0
Date: Sun, 23 Mar 2025 09:04:50 +0000
Message-ID: <391700.c2746101925@nixpkgs.nixlore.dev>
In-Reply-To: <391700@nixpkgs.nixlore.dev>
References: <391700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391700#issuecomment-2746101925
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the guidance. You can merge now?

The issue with default env vars is still unresolved. Please change to something like:

```
process.env.REDOCLY_TELEMETRY = process.env.REDOCLY_TELEMETRY || "off";
process.env.REDOCLY_SUPPRESS_UPDATE_NOTICE = process.env.REDOCLY_SUPPRESS_UPDATE_NOTICE || "true ";
```
