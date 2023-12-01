From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sagittarius-scheme: unbreak on darwin
Date: Fri, 01 Dec 2023 06:25:53 +0000
Message-ID: <271361.c1835538171@nixpkgs.nixlore.dev>
In-Reply-To: <271361@nixpkgs.nixlore.dev>
References: <271361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271361#issuecomment-1835538171
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My mistake looks like `aarch64-darwin` support will be [added in the next release](https://bitbucket.org/ktakashi/sagittarius-scheme/commits/c4216ea109fb9729442d8c17ab0b2b3c309ef483). In the mean time would you remove it from supported platforms/mark as broken?
