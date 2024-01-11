From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-licenses: fix returning empty output when GOROOT differs from built environment
Date: Thu, 11 Jan 2024 10:54:13 +0000
Message-ID: <279620.r1815253953@nixpkgs.nixlore.dev>
In-Reply-To: <279620@nixpkgs.nixlore.dev>
References: <279620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279620#pullrequestreview-1815253953
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Other than a small nit-pick, this LGTM.
It's unfortunate that we have to pull in the entire Go package, just to get the path to GOROOT. But I don't know how else to do it since the upstream package seems to be written this way, so let's do it this way.

Reviewed-by: Luflosi <Luflosi@users.noreply.github.com>
