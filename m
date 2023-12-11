From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbig2dec: Fix cross-compilation
Date: Mon, 11 Dec 2023 21:20:14 +0000
Message-ID: <273610.c1850906109@nixpkgs.nixlore.dev>
In-Reply-To: <273610@nixpkgs.nixlore.dev>
References: <273610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273610#issuecomment-1850906109
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative solution I've seen is this: `configureScript = "./autogen.sh";`.
