From: "mgdigital" <mgdigital@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitmagnet: 0.7.14 -> 0.8.0
Date: Thu, 09 May 2024 07:49:54 +0000
Message-ID: <309673.c2102140380@nixpkgs.nixlore.dev>
In-Reply-To: <309673@nixpkgs.nixlore.dev>
References: <309673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309673#issuecomment-2102140380
X-GitHub-Login: mgdigital
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mgdigital have you tested this?

I haven't tested but looks like it should work - do we maybe wanna add this `ldflags` option which would make the version number available in the UI/API: https://github.com/bitmagnet-io/bitmagnet/blob/main/Dockerfile#L14

```
-X github.com/bitmagnet-io/bitmagnet/internal/version.GitTag=v${version}
```
