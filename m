From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: passthru postExtract option to wrapType2
Date: Wed, 30 Apr 2025 20:19:52 +0000
Message-ID: <399356.c2843188656@nixpkgs.nixlore.dev>
In-Reply-To: <399356@nixpkgs.nixlore.dev>
References: <399356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399356#issuecomment-2843188656
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For reference, I also created a PR to update the documentation: #402756 (where the pattern of postExtract + wrapType2 is now discouraged)

Nice, I'm good with this. In that case, will close this PR and we can stick with the `wrapAppImage` + `passthru.src` approach.

Quick question - is there a difference between `passthru.src = src` and `inherit src`? Doesn't the latter desugar to `src = src`?
