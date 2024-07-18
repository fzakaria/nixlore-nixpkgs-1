From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victoriametrics: 1.101.0 -> 1.102.0
Date: Thu, 18 Jul 2024 20:34:55 +0000
Message-ID: <328043.r2186847597@nixpkgs.nixlore.dev>
In-Reply-To: <328043@nixpkgs.nixlore.dev>
References: <328043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328043#pullrequestreview-2186847597
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm for vmagent.

**HINT:** For the poor soul that reads this message because vmagent authentication or any other authentication is now broken on their system.

Please read the [Release notes for 1.102.0-rc2](https://github.com/VictoriaMetrics/VictoriaMetrics/releases/tag/v1.102.0-rc2). Your passwordFile contains spaces and they are no longer trimmed by VictoriaMetrics things.

Reviewed-by: Shawn8901 <Shawn8901@users.noreply.github.com>
