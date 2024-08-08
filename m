From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] librnd, pcb-rnd, sch-rnd init
Date: Thu, 08 Aug 2024 09:07:21 +0000
Message-ID: <332648.c2275325551@nixpkgs.nixlore.dev>
In-Reply-To: <332648@nixpkgs.nixlore.dev>
References: <332648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332648#issuecomment-2275325551
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The usual pattern for such a scenario would be adding `passthru.withPlugins = ps: ...` and accommodating the plugins maybe under `passthru.plugins`.
