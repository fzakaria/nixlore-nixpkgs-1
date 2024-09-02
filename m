From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] knot-dns: 3.3.9 -> 3.4.0
Date: Mon, 02 Sep 2024 12:58:49 +0000
Message-ID: <338995.c2324703921@nixpkgs.nixlore.dev>
In-Reply-To: <338995@nixpkgs.nixlore.dev>
References: <338995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338995#issuecomment-2324703921
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
vm-test-run-prometheus-knot-exporter> knot # [   11.815793] knotd[832]: error: config, file '/nix/store/w9q98saqnyh2kgr4602vzmkvn0lz4nlp-knot.conf', line 9, item 'journal-db', value '/var/lib/knot/journal' (invalid item)
vm-test-run-prometheus-knot-exporter> knot # [   11.821736] knotd[832]: critical: failed to load configuration file '/nix/store/w9q98saqnyh2kgr4602vzmkvn0lz4nlp-knot.conf' (invalid item)
