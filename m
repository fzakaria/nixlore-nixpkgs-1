From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Fri, 13 Sep 2024 05:59:53 +0000
Message-ID: <298944.c2348094907@nixpkgs.nixlore.dev>
In-Reply-To: <298944@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#issuecomment-2348094907
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phaer can we also improve mac browsers support in this pr? Right now we just run `playwright install` to fetch browsers but this lead to the https://github.com/NixOS/nixpkgs/issues/267894 Do you see any problems if we just fetchzip mac browsers instead?  https://github.com/microsoft/playwright/blob/cd4dabef8bd0c80cf91c93fd170be1aaf87cc7a9/packages/playwright-core/src/server/registry/index.ts#L77
