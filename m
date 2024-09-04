From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] OpenSSL maintenance 2024/09
Date: Wed, 04 Sep 2024 22:07:50 +0000
Message-ID: <339614.c2330238158@nixpkgs.nixlore.dev>
In-Reply-To: <339614@nixpkgs.nixlore.dev>
References: <339614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339614#issuecomment-2330238158
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently testing if some important packages like systemd still build with OpenSSL 3.3. Therefore some more patches are included. I needed to bump ibm-sw-tpm2 and use a better maintained swtpm for tests in tpm2-tss to work.
