From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixpkgs-manual: enable Markdown formatting with Prettier
Date: Sun, 11 May 2025 09:54:34 +0000
Message-ID: <400369.r2831327144@nixpkgs.nixlore.dev>
In-Reply-To: <400369@nixpkgs.nixlore.dev>
References: <400369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400369#pullrequestreview-2831327144
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Add a new check nixpkgs-manual.tests.check-formatting (https://github.com/NixOS/nixpkgs/commit/541861cefb2be3dbdc5702f57fdc470f0751bd16) using [prettier](https://prettier.io/)

A formatting check that just fails a CI job is bad UX. There should be a way for users to automatically run this as well. See my comment in https://github.com/NixOS/nixpkgs/pull/396914#issuecomment-2869661993 - this should be part of `treefmt` ideally.
