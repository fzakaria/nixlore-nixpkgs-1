From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rustls-libssl
Date: Fri, 06 Dec 2024 14:04:13 +0000
Message-ID: <310173.c2523321876@nixpkgs.nixlore.dev>
In-Reply-To: <310173@nixpkgs.nixlore.dev>
References: <310173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310173#issuecomment-2523321876
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rustls is performing much better than openssl in multi-threaded scenarios, with better scaling:   https://www.phoronix.com/news/Rustls-Multi-Threading-Perf
