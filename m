From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] CUDA EULA references
Date: Fri, 20 Oct 2023 09:45:28 +0000
Message-ID: <261720.c1772416458@nixpkgs.nixlore.dev>
In-Reply-To: <261720@nixpkgs.nixlore.dev>
References: <261720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261720#issuecomment-1772416458
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, okay. I don't think single-package licenses necessarily need to live in lib.licenses, but it ends up being multiple packages it definitely makes sense for them to be in lib.licenses.
