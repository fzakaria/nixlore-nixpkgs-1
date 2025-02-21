From: "joehan" <joehan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firebase tools: 13.30.0 -> 13.31.2
Date: Fri, 21 Feb 2025 20:36:51 +0000
Message-ID: <382118.c2675494224@nixpkgs.nixlore.dev>
In-Reply-To: <382118@nixpkgs.nixlore.dev>
References: <382118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382118#issuecomment-2675494224
X-GitHub-Login: joehan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firebase-tools maintainer here - chiming in to keep an eye on this and help out if needed.

The shrinkwrap changes that @vkryachko mentioned were a result of adding overrides for ajv and ajv-format (https://github.com/firebase/firebase-tools/blob/master/package.json#L261).
