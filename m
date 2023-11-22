From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add prometheus-mongodb-exporter
Date: Wed, 22 Nov 2023 00:16:30 +0000
Message-ID: <268991.r1743357511@nixpkgs.nixlore.dev>
In-Reply-To: <268991@nixpkgs.nixlore.dev>
References: <268991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268991#pullrequestreview-1743357511
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please split the package addition and the module addition to two commits.

The commit messages should look like:
- `prometheus-mongodb-exporter: init at <version>`
- `nixos/prometheus-mongodb-exporter: init module`

Otherwise LGTM.
