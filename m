From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grafana-alloy: init at 1.1.1
Date: Thu, 06 Jun 2024 18:48:36 +0000
Message-ID: <317741.r2102814684@nixpkgs.nixlore.dev>
In-Reply-To: <317741@nixpkgs.nixlore.dev>
References: <317741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317741#pullrequestreview-2102814684
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Also, @flokli, your [grafana-agent: set mainProgram](https://github.com/NixOS/nixpkgs/pull/317741/commits/a803fc889bb26dd7518f8874d095d231342bce0d) commit reads `grafana-agent`, not `grafana-alloy`.
You mixed that up.

We should probably just squash all of this into a single commit called
`grafana-alloy: init at 1.1.1`
