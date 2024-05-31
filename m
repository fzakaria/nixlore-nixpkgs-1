From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: deprecate aliases
Date: Fri, 31 May 2024 13:23:34 +0000
Message-ID: <315643.c2142159576@nixpkgs.nixlore.dev>
In-Reply-To: <315643@nixpkgs.nixlore.dev>
References: <315643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315643#issuecomment-2142159576
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why did you decide that aliases are no longer needed?

These aliases are (very) old and deprecated. The deprecation notice should have been done much sooner. Ideally each package should have only a single way of referencing it and the name format should be standardized.

Aliases will still exist, whenever necessary but for a temporary period, on NixOS release, aliases are converted into deprecation notice. And deprecation notices are removed.

Deprecation notice have a date in them because they are temporary and to be removed.
