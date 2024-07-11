From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis-bin: 5.0.5 -> 6.0.0
Date: Thu, 11 Jul 2024 03:01:46 +0000
Message-ID: <326082.c2221902809@nixpkgs.nixlore.dev>
In-Reply-To: <326082@nixpkgs.nixlore.dev>
References: <326082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326082#issuecomment-2221902809
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Ramblurr ,

Code LGTM, thanks for working on this.

Unless we want to maintain both rolling and stable releases, let's stay on stable releases. The application is highly stateful and it is better to be safe. I haven't checked backport policies in Nixpkgs, but barring any breaking changes, there shouldn't be any issue with backport.
