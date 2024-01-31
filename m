From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: 2.55.0 -> 2.56.0
Date: Wed, 31 Jan 2024 08:04:53 +0000
Message-ID: <281183.c1918583348@nixpkgs.nixlore.dev>
In-Reply-To: <281183@nixpkgs.nixlore.dev>
References: <281183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281183#issuecomment-1918583348
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@katexochen I'll try and find time to review it, this week-end, if I cannot, I'll let you know as soon as possible

So far, my understanding is that testing this PR shows :
- self-test of the CLI passes
- pytest are also green besides the ones that were added to be ignored.

Do you agree ?
