From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: systemd-resolved Detected conflict on hostname
Date: Mon, 02 Jun 2025 13:33:34 +0000
Message-ID: <412777.c2930753045@nixpkgs.nixlore.dev>
In-Reply-To: <412777@nixpkgs.nixlore.dev>
References: <412777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412777#issuecomment-2930753045
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the resolved module is outdated and doesn't conform to RFC 42 anyway, my plan was to refactor that first then use that in the check.
