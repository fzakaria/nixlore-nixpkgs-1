From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `security.acme` requires too strict assertions.
Date: Fri, 17 Jan 2025 18:37:58 +0000
Message-ID: <370825.c2598977183@nixpkgs.nixlore.dev>
In-Reply-To: <370825@nixpkgs.nixlore.dev>
References: <370825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370825#issuecomment-2598977183
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man I absolutely agree, and that ties into the way I was thinking about it, though I was imagining a separate flag (security.acme.defaults.emailFromEnvironment = true).  However, since "from_environment" is not a valid email address, a sentinel value works as well, though I'm not sure how common a pattern that is elsewhere in nixpgs.
