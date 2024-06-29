From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Sat, 29 Jun 2024 22:40:06 +0000
Message-ID: <309100.c2198364555@nixpkgs.nixlore.dev>
In-Reply-To: <309100@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#issuecomment-2198364555
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK This looks good in principal, but I tend to think it will be beneficial to add the missing options to the `pnpm.fetchDeps` function and to the `pnpm.configHook`. Do you think you can work on that @pyrox0 ? This would make this packaging much more elegant and it may be beneficial for future usages of these attributes, especially for packages that use workspaces.
