From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdkafka: switch to cmake, split outputs, remove static library from non-static targets, fix static build
Date: Mon, 21 Oct 2024 23:10:17 +0000
Message-ID: <349725.c2427899978@nixpkgs.nixlore.dev>
In-Reply-To: <349725@nixpkgs.nixlore.dev>
References: <349725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349725#issuecomment-2427899978
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I force-pushed because I saw a failure for `rdkafka` on `*-darwin` in the CI.

@tobim Thank you for testing, can I ask you to see whether `rdkafka` and `pkgsStatic.rdkafka` still work on `aarch64-darwin`?
