From: "ozwaldorf" <ozwaldorf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-dcap-default-qpl: init at version 1.21
Date: Fri, 03 Oct 2025 16:30:44 +0000
Message-ID: <338278.c3366373340@nixpkgs.nixlore.dev>
In-Reply-To: <338278@nixpkgs.nixlore.dev>
References: <338278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338278#issuecomment-3366373340
X-GitHub-Login: ozwaldorf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and moved the package to the proper location next to the azure plugin.

It's worth noting that intel has mentioned no longer releasing new versions of this with the DCAP repository tags, and either:
1) The old version can continue to be used (this package)
2) Another alternative should be used like the azure plugin
3) Intel PCS should be accessed directly over HTTPS
