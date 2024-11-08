From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {apache,caddy,nginx}: not "before" ACME certs using DNS validation
Date: Fri, 08 Nov 2024 09:44:07 +0000
Message-ID: <336412.r2423227426@nixpkgs.nixlore.dev>
In-Reply-To: <336412@nixpkgs.nixlore.dev>
References: <336412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336412#pullrequestreview-2423227426
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for digging into that test failure. 😄 The race between the web servers and the cert renewal has plagued the test suite for quite some time. Hopefully this results in less flakey tests overall.

Approved I just have one question about a change.

Reviewed-by: m1cr0man <m1cr0man@users.noreply.github.com>
