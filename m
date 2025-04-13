From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.2.8 -> 2.2.10
Date: Sun, 13 Apr 2025 17:03:19 +0000
Message-ID: <398057.c2800034155@nixpkgs.nixlore.dev>
In-Reply-To: <398057@nixpkgs.nixlore.dev>
References: <398057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398057#issuecomment-2800034155
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `libffi` modification in the `postPatch` phase needs an adjustment, the changelog mentions a libffi crate upgrade.
