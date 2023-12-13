From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: 5.19 -> 5.20
Date: Wed, 13 Dec 2023 09:44:01 +0000
Message-ID: <273782.c1853581494@nixpkgs.nixlore.dev>
In-Reply-To: <273782@nixpkgs.nixlore.dev>
References: <273782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273782#issuecomment-1853581494
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "relicense" to AGPL3 is not 100% accurate. Canonical employee contributions have been relicensed and future contributions will be under AGPL3 but the *current code base* includes Apache-2 licensed community contributions (lots of them). That makes the current release some unclear dual license situation with a mix of APL2 and AGPL3. Canonical has not properly called out this situation either at the project level nor in the relevant source files.
