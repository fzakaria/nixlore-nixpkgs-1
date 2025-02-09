From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lib/utils: genJqSecretsReplacementSnippet incorrectly uses `$` to on arithmetic variable, failing shellCheck
Date: Sun, 09 Feb 2025 06:17:31 +0000
Message-ID: <380536.c2646089557@nixpkgs.nixlore.dev>
In-Reply-To: <380536@nixpkgs.nixlore.dev>
References: <380536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380536#issuecomment-2646089557
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that should indeed be the fix. Could you submit a PR and ping me in it?
