From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmate-ssh-server: fix tmate-client-config script
Date: Sun, 26 Nov 2023 02:34:31 +0000
Message-ID: <269954.r1749256529@nixpkgs.nixlore.dev>
In-Reply-To: <269954@nixpkgs.nixlore.dev>
References: <269954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269954#pullrequestreview-1749256529
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you also remove `sd` from `runtimeInputs`?
