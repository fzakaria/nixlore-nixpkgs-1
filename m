From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: 8.0.7 -> 8.0.8, init 8.0.4xx
Date: Tue, 20 Aug 2024 02:36:57 +0000
Message-ID: <335861.c2297852824@nixpkgs.nixlore.dev>
In-Reply-To: <335861@nixpkgs.nixlore.dev>
References: <335861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335861#issuecomment-2297852824
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see #335969

> Also this is rather alarming

>    building Microsoft.AspNetCore.App.Runtime.linux-musl-arm-8.0.8 (unpackPhase): install: skipping file '/dev/fd/63', as it was replaced while being copied

I also saw this when testing on darwin
