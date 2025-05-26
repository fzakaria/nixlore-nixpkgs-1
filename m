From: "dyamon" <dyamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Mon, 26 May 2025 07:05:11 +0000
Message-ID: <409848.c2908780350@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-2908780350
X-GitHub-Login: dyamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah thanks, yeah I took the time to read something about the release cycle and didn't know about all the `staging`, `staging-next`, etc.

So my installation is user-only and I can confirm that turning off sandboxing worked in this case.
