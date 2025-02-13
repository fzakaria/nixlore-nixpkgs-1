From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pomegranate: 0.14.8 -> 1.1.0
Date: Thu, 13 Feb 2025 00:00:07 +0000
Message-ID: <381588.c2655115473@nixpkgs.nixlore.dev>
In-Reply-To: <381588@nixpkgs.nixlore.dev>
References: <381588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381588#issuecomment-2655115473
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But it's like, breaking an entire module.

Well, yes but currently `pomegranate` is failing entirely, so `cnvkit` cannot even evaluate.

I am not sure if the current version of `pomegranate` can easily be fixed.

- Choice 1 (current `master`): both `pomegranate` and `cnvkit` are broken
- Choice 2 (this PR): update and fix `pomegranate`, fix `cnvkit` (except `pomegranate` support)
- Choice 3 (hypothetical): fix `pomegranate` 0.14.8 and fix `cnvkit`
