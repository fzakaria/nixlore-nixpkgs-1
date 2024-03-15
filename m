From: "mihaimaruseac" <mihaimaruseac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.magika: init at 0.5.0
Date: Fri, 15 Mar 2024 00:40:42 +0000
Message-ID: <291462.c1998700896@nixpkgs.nixlore.dev>
In-Reply-To: <291462@nixpkgs.nixlore.dev>
References: <291462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291462#issuecomment-1998700896
X-GitHub-Login: mihaimaruseac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems onnx fails to initialize its runtime, but I thought this would be caught by other packages that depend on it. Unfortunately I cannot debug further, so I've used `meta.broken` to skip (if I read the manual correctly).
