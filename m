From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/postgresql: Regression for syscall filters
Date: Thu, 27 Feb 2025 17:48:28 +0000
Message-ID: <385603.c2688681305@nixpkgs.nixlore.dev>
In-Reply-To: <385603@nixpkgs.nixlore.dev>
References: <385603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385603#issuecomment-2688681305
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kr-nn I don't think https://github.com/NixOS/nixpkgs/commit/37372eb227a7324a1b03900d8776b013076d87dd#commitcomment-153094662 is the root cause. Hardening was added in https://github.com/NixOS/nixpkgs/pull/344925 cc @Ma27
