From: "eflanagan0" <eflanagan0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx, libmodsecurity update metadata to owasp-modsecurity
Date: Fri, 19 Apr 2024 14:01:24 +0000
Message-ID: <305313.c2066654061@nixpkgs.nixlore.dev>
In-Reply-To: <305313@nixpkgs.nixlore.dev>
References: <305313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305313#issuecomment-2066654061
X-GitHub-Login: eflanagan0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested standalone library with:
```
./result/bin/modsec-rules-check ./result/share/modsecurity/modsecurity.conf-recommended 
 : ./result/share/modsecurity/modsecurity.conf-recommended  --  Loaded 7 rules.
Test ok.
```
I'm unsure how to test the nginx module integration so did not do that.
