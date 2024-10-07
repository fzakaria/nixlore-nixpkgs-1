From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] OpenSSL-related fixes for staging-next (2024-10-02)
Date: Mon, 07 Oct 2024 04:32:25 +0000
Message-ID: <345998.c2395872583@nixpkgs.nixlore.dev>
In-Reply-To: <345998@nixpkgs.nixlore.dev>
References: <345998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345998#issuecomment-2395872583
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if it makes sense to have package name churn because my hope is that we can drop 3.0 in 25.05, given that the only issues with 3.3 have been too‐small RSA keys in tests and weird build systems like EDK2 that are poking at internal headers because they expect vendored sources.
