From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: add avxSupport override
Date: Tue, 04 Jun 2024 15:41:44 +0000
Message-ID: <299603.r2096773736@nixpkgs.nixlore.dev>
In-Reply-To: <299603@nixpkgs.nixlore.dev>
References: <299603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299603#pullrequestreview-2096773736
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

NixOS currently targets `x86-64-v2` which does not include AVX, so defaulting to disable the extra ricing of upstream is sensible.

However, we have an extra mechanism here `stdenv.hostPlatform.avxSupport`, so please use it.
