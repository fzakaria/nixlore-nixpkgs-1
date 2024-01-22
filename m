From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] healthchecks: 2.10 -> 3.1
Date: Mon, 22 Jan 2024 12:23:49 +0000
Message-ID: <282497.r1836345472@nixpkgs.nixlore.dev>
In-Reply-To: <282497@nixpkgs.nixlore.dev>
References: <282497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282497#pullrequestreview-1836345472
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Currently broken, going to take me a few days to look at it in detail

```
vm-test-run-healthchecks> machine # [    7.971984] manage.py[865]:   File "/nix/store/1m3bkvdnhzv435kgsmv2x7p6bjcabdwh-healthchecks-3.1/opt/healthchecks/hc/set>
vm-test-run-healthchecks> machine # [    7.983773] manage.py[865]:     import django_stubs_ext
vm-test-run-healthchecks> machine # [    7.984819] manage.py[865]: ModuleNotFoundError: No module named 'django_stubs_ext'
```
