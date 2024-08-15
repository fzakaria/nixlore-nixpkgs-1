From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: awscli2
Date: Thu, 15 Aug 2024 12:40:34 +0000
Message-ID: <334730.c2291195193@nixpkgs.nixlore.dev>
In-Reply-To: <334730@nixpkgs.nixlore.dev>
References: <334730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334730#issuecomment-2291195193
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found this problem yesterday and I confirm, that applying the patch from https://github.com/aws/aws-cli/pull/8838 fixes the build.
