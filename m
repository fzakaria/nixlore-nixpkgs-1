From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-bin: don't wrap inside libexec
Date: Fri, 28 Feb 2025 14:11:13 +0000
Message-ID: <384865.c2690745879@nixpkgs.nixlore.dev>
In-Reply-To: <384865@nixpkgs.nixlore.dev>
References: <384865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384865#issuecomment-2690745879
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU this wrapping hack is not needed once we bump electron as in: https://github.com/NixOS/nixpkgs/pull/385597 Then we can safely remove it.
