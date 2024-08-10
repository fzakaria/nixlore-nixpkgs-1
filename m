From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpm.fetchDeps: Add workspace and custom pnpm config commands support
Date: Sat, 10 Aug 2024 22:13:43 +0000
Message-ID: <323493.c2282296351@nixpkgs.nixlore.dev>
In-Reply-To: <323493@nixpkgs.nixlore.dev>
References: <323493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323493#issuecomment-2282296351
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The resulting dependencies for the packages `bash-language-server` and `astro-language-server` do not change if `pnpmWorkspace` is set. The hashes and the content of the dependencies is the same, regardless of the value of `pnpmWorkspace`.
I think this PR needs rework for the parameter `pnpmWorkspace`.
