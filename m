From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: respect boot java runtime settings
Date: Sat, 08 Jun 2024 08:10:56 +0000
Message-ID: <306712.r2105796662@nixpkgs.nixlore.dev>
In-Reply-To: <306712@nixpkgs.nixlore.dev>
References: <306712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306712#pullrequestreview-2105796662
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching the upstream launcher script seems rather brittle. Would you be able to achieve the desired result by overriding the `jdk` argument, like: `jetbrains.mps.override { jdk = some-other-jdk; }`? Or alternatively, setting `MPS_JDK` to an empty string?
