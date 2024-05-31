From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulumi-esc: init 0.9.0
Date: Fri, 31 May 2024 23:44:20 +0000
Message-ID: <316044.r2091852129@nixpkgs.nixlore.dev>
In-Reply-To: <316044@nixpkgs.nixlore.dev>
References: <316044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316044#pullrequestreview-2091852129
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Mostly looks good. I suggest using `nixfmt-rfc-style` to format per [RFC 166](https://github.com/NixOS/rfcs/pull/166). Additionally, please change the `Pulumi esc` in the title to match the `pname` (here, this is `pulumi-esc`).
