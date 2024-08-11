From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Sun, 11 Aug 2024 17:38:52 +0000
Message-ID: <332612.c2282834991@nixpkgs.nixlore.dev>
In-Reply-To: <332612@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#issuecomment-2282834991
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two extra ideas:
- rename this to `installArtifacts`,  since it is a more general name than `installShellFiles`
  - green alias
- include other artifact installers like `installDoc`
