From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: awscli2
Date: Thu, 15 Aug 2024 10:59:39 +0000
Message-ID: <334730.c2291074336@nixpkgs.nixlore.dev>
In-Reply-To: <334730@nixpkgs.nixlore.dev>
References: <334730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334730#issuecomment-2291074336
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe fixed by [aws/aws-cli#8838](https://github.com/aws/aws-cli/pull/8838) ?

That looks correct. Looks like it has been open for 2 weeks: should we cherry pick the patch or disable the test(s)?
