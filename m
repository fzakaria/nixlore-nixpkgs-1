From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openclonk: unbreak
Date: Mon, 11 Dec 2023 13:37:57 +0000
Message-ID: <273420.c1850096544@nixpkgs.nixlore.dev>
In-Reply-To: <273420@nixpkgs.nixlore.dev>
References: <273420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273420#issuecomment-1850096544
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now pulling the GCC patch from the upstream PR. The GCC 13 part seems unneeded for 8.1, the package builds well with `gcc13Stdenv`.
