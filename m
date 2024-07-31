From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Wed, 31 Jul 2024 15:44:54 +0000
Message-ID: <330589.c2260829666@nixpkgs.nixlore.dev>
In-Reply-To: <330589@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#issuecomment-2260829666
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee on the unused code: it's tricky... indeed leaving the attributes in the argument gives a hint at the interface, but it's highly idiomatic about the Nix language, you kinda have to know to know how to read that. I'd prefer to be explicit in the doc comments and not block this on improving automation, which will take a while even if you may decide it's a good thing to accommodate.
