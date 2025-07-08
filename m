From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beancount: Plugins missing
Date: Tue, 08 Jul 2025 10:57:27 +0000
Message-ID: <423406.c3048410961@nixpkgs.nixlore.dev>
In-Reply-To: <423406@nixpkgs.nixlore.dev>
References: <423406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423406#issuecomment-3048410961
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Beancount was updated to v3 in NixOS 25.05 and it seems that this plugin was removed from v3
https://groups.google.com/g/beancount/c/LNDGdrCNa54/m/2yHIWADcAQAJ?pli=1. 
There is unbundled version of this plugin at https://github.com/beancount/beanlabs/blob/master/beanlabs/plugins/forecast.py but it is not packaged in nixpkgs.

You could try to use v2 version of beancount via `beancount_2` or package this plugin for beancount3.
