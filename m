From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update package.nix
Date: Sun, 06 Jul 2025 20:20:14 +0000
Message-ID: <423017.c3042504432@nixpkgs.nixlore.dev>
In-Reply-To: <423017@nixpkgs.nixlore.dev>
References: <423017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423017#issuecomment-3042504432
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Do not overwrite the default template, it has a checklist that's important for both reviewers (we can see what you have done of those actions) and you, the submitter (the last item links to the docs you must read before submitting and kinda acts like a self-check: "yes, i have read those docs")
- And read those docs on commit conventions

A tip: you can restore the template without closing the PR and opening a new one, just copy it from another PR, uncheck all items and check those you performed
