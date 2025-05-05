From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.k3s: There is no way of uninstalling, breaking reproducibility
Date: Mon, 05 May 2025 18:07:27 +0000
Message-ID: <404216.c2851897322@nixpkgs.nixlore.dev>
In-Reply-To: <404216@nixpkgs.nixlore.dev>
References: <404216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404216#issuecomment-2851897322
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it should be more of an interactive cli command that performs the reset because it's unclear to me what the semantic of a clusterReset option would be. Also feels a bit dangerous if someone rollsback to an older generation with this flag enabled.
