From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] major updates 2025-03-03
Date: Fri, 07 Mar 2025 15:30:36 +0000
Message-ID: <386892.c2706744213@nixpkgs.nixlore.dev>
In-Reply-To: <386892@nixpkgs.nixlore.dev>
References: <386892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386892#issuecomment-2706744213
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Why the brotlicffi removal from requests? I think we want to provide brotli compression support by default. https://github.com/psf/requests/blob/1764cc938efc3cc9720188dfa6c3852c45211aa0/docs/community/faq.rst#encoded-data

Also, this broke the tests of google-resumable-media, which just expect brotli support :man_facepalming:
