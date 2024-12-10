From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-12-04
Date: Tue, 10 Dec 2024 12:23:48 +0000
Message-ID: <361878.c2531493348@nixpkgs.nixlore.dev>
In-Reply-To: <361878@nixpkgs.nixlore.dev>
References: <361878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361878#issuecomment-2531493348
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've lost most of finished binaries due to a buildEnv fix (#363710), e.g. rebuilding darwin stdenvs, so let's pull more of `staging`, too.
