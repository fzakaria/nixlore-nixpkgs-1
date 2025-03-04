From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] build-support/php: refactor build scripts
Date: Tue, 04 Mar 2025 21:13:45 +0000
Message-ID: <386757.c2698921861@nixpkgs.nixlore.dev>
In-Reply-To: <386757@nixpkgs.nixlore.dev>
References: <386757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386757#issuecomment-2698921861
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > deployer, phing, psysh, phpinsights, paratest, pest have different hash.
> 
> This is worrying me. I will first investigate later on why this.

Fetchers' change of hashing would be a sjgnificant backward incompatibility, which would hardly be remedied just by a tree-wide hash update.

Output diff across the change might help with the investigation.
