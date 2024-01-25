From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: init at 0.5.0
Date: Thu, 25 Jan 2024 20:07:53 +0000
Message-ID: <277116.c1910911647@nixpkgs.nixlore.dev>
In-Reply-To: <277116@nixpkgs.nixlore.dev>
References: <277116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277116#issuecomment-1910911647
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! I don't think I fully understand what the issue here is but I'd be happy to change the `meta.platforms` to something that's more sustainable if that helps in the future. LMK what you think would make sense here.

Basically, the infrastructure is supposed to test each PR against multiple architectures. Here, we are waiting for more than a day for these tests to start.
This is too long and demotivating for contributors, including me. I hope the situation will improve at some point...
