From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name: remove unused arguments
Date: Sat, 20 Jul 2024 21:54:14 +0000
Message-ID: <328726.c2241305439@nixpkgs.nixlore.dev>
In-Reply-To: <328726@nixpkgs.nixlore.dev>
References: <328726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328726#issuecomment-2241305439
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without automated linting, isn't it inevitable for these problems to reoccur?

Well someone commented about adding a GitHub action https://github.com/NixOS/nixpkgs/issues/313981#issuecomment-2232074936, but I am not sure how to setup up properly to nixpkgs standards, and I discussed with @wegank  about it who told me:
> *I'd consider making a workflow for deadnix a much less important thing 
Unless deadnix becomes official (like nixfmt-rfc-style) or is proven to be error-free*
