From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: use binaryWrapper on darwin
Date: Wed, 14 May 2025 01:40:21 +0000
Message-ID: <404775.c2878382100@nixpkgs.nixlore.dev>
In-Reply-To: <404775@nixpkgs.nixlore.dev>
References: <404775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404775#issuecomment-2878382100
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can land this patch if it switches to binary wrapper for darwin only since we don't care about `--run` on this platform (native messaging hosts are broken in the wrapper for darwin anyway).
