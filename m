From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-bin: don't wrap inside libexec
Date: Fri, 28 Feb 2025 15:00:09 +0000
Message-ID: <384865.c2690861257@nixpkgs.nixlore.dev>
In-Reply-To: <384865@nixpkgs.nixlore.dev>
References: <384865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384865#issuecomment-2690861257
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One question I still don't have an answer to is: with this PR, the `/libexec/` electron binary will not be wrapped to fix the 16k issue. AFAIU the `/libexec` binary is the one that is used to build other apps. Does it mean that all apps that use electron-dist binary will again be affected by the 16k issue (until electron is upgraded)? Are we regressing here?
