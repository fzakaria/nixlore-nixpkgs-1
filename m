From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer: 1.3.1 -> 1.3.2
Date: Thu, 13 Jun 2024 19:33:14 +0000
Message-ID: <315423.c2166624195@nixpkgs.nixlore.dev>
In-Reply-To: <315423@nixpkgs.nixlore.dev>
References: <315423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315423#issuecomment-2166624195
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is it nontrivial to bump the dependency in Apptainer 1.2.5?
> 
> It'll be trivial, as most updates I could recall were simple version bumps. The actual case depends on the test result after bumping.

The only nontrivial` apptainer`-specific change between Nixpkgs 23.11 and Nixpkgs 24.05 is #280076. Let's just bump Apptainer to 1.3.2 on Nixpkgs 23.11.
