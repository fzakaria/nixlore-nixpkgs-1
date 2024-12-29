From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: remove unnecessary libpromhttp dependency, fix build
Date: Sun, 29 Dec 2024 14:33:38 +0000
Message-ID: <369142.c2564743547@nixpkgs.nixlore.dev>
In-Reply-To: <369142@nixpkgs.nixlore.dev>
References: <369142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369142#issuecomment-2564743547
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR reworked the prometheus endpoint https://github.com/coturn/coturn/pull/1591

Since the latest release libpromhttp is no longer used
