From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridge is incompatible with wine 9.5
Date: Sat, 06 Apr 2024 02:44:33 +0000
Message-ID: <300755.c2040899835@nixpkgs.nixlore.dev>
In-Reply-To: <300755@nixpkgs.nixlore.dev>
References: <300755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300755#issuecomment-2040899835
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can yabridge use the stable Wine package? It’s updated annually except for occasional bug fix releases. It’s currently Wine 9.0.

From what I know, yabridge requires wine-staging but it's usually a few months behind. The project readme always had a downgrade section telling you to downgrade to a specific version.
There's an open issue for it on the yabridge repo: (https://github.com/robbert-vdh/yabridge/issues/320)
