From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: build from source
Date: Thu, 21 Mar 2024 09:56:04 +0000
Message-ID: <291640.c2011788516@nixpkgs.nixlore.dev>
In-Reply-To: <291640@nixpkgs.nixlore.dev>
References: <291640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291640#issuecomment-2011788516
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would think that if the official darwin builders don't enable the sandbox, then as long as this PR works with the sandbox disabled, it shouldn't block us from potentially merging. So I'd suggest we resolve the conflicts that have arisen here, and then find a merger.
