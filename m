From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_28: remove
Date: Fri, 27 Dec 2024 23:43:55 +0000
Message-ID: <365391.c2564095321@nixpkgs.nixlore.dev>
In-Reply-To: <365391@nixpkgs.nixlore.dev>
References: <365391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365391#issuecomment-2564095321
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there will presumably be k8s security fixes over the next half a year, we should probably set `knownVulnerabilities` on stable, as we do for EOL JDKs, browser engines, Node.js versions, etc.
