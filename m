From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Thu, 20 Mar 2025 19:20:44 +0000
Message-ID: <388463.c2741448922@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2741448922
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@2xsaiko what's your opinion on using options like `sslServerCert`, `enablePAM`, `enableQuota`, etc. to set parts of the config file now that there's a `settings` option? Do you think we should carry some of them over for setup convenience or just have users configure everything themselves via `settings`?
