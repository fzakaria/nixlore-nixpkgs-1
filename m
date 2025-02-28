From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] element-{web,desktop}: 1.11.91 -> 1.11.95
Date: Fri, 28 Feb 2025 09:39:18 +0000
Message-ID: <381196.c2690181659@nixpkgs.nixlore.dev>
In-Reply-To: <381196@nixpkgs.nixlore.dev>
References: <381196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381196#issuecomment-2690181659
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `aarch64-darwin`, some nodejs import error pops up, but the app runs fine otherwise. A lot of `ENOENT` for translation files are thrown in the `stderr` (also `aarch64-darwin`), but the language selector in the app works - and the sidebar icon is a generic Electron Icon titled `Electron`, so something is still off :/
