From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages_8_20: fix sort instability
Date: Sun, 22 Jun 2025 17:00:42 +0000
Message-ID: <418946.c2994323239@nixpkgs.nixlore.dev>
In-Reply-To: <418946@nixpkgs.nixlore.dev>
References: <418946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418946#issuecomment-2994323239
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is rather theoretical since comparison keys come from an attrset, hence are all distinct, but why not.
