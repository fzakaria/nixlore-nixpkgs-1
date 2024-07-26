From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixd: 2.2.3 -> 2.3.0
Date: Fri, 26 Jul 2024 18:25:14 +0000
Message-ID: <330206.c2253263733@nixpkgs.nixlore.dev>
In-Reply-To: <330206@nixpkgs.nixlore.dev>
References: <330206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330206#issuecomment-2253263733
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @redyf, I kindly ask do we need to add `python312` in nativeBuildInputs? Or it is already included?
> 
> Also, I very appreciate many contributions you did for this project, would you like to become a maintainer of this package?

Hey inclyc, the package was built successfully without it. However I didn't notice that there was a PR adding it in the official nixd repo 5 days ago. I believe it's better to add it in this PR too.
Also yes, I'd love to become a maintainer :smiley:
