From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: add CoreServices framework on Darwin
Date: Sat, 27 Jul 2024 15:51:01 +0000
Message-ID: <330442.c2254184155@nixpkgs.nixlore.dev>
In-Reply-To: <330442@nixpkgs.nixlore.dev>
References: <330442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330442#issuecomment-2254184155
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 330442` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- lbd

  1 package failed to build:

- nmapsi4

  12 packages built:

- acme-sh
- asn
- bind
- bind.dev
- dig (bind.dnsutils ,dig.dev ,dig.dnsutils ,dig.host ,dig.lib ,dig.man ,dnsutils ,dnsutils.dev ,dnsutils.dnsutils ,dnsutils.host ,dnsutils.lib ,dnsutils.man)
- host (bind.host ,host.dev ,host.dnsutils ,host.host ,host.lib ,host.man)
- bind.lib
- bind.man
- checkSSLCert
- inxi
- testssl
- twa
