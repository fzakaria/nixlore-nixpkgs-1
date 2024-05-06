From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlivePackages: init
Date: Mon, 06 May 2024 17:10:03 +0000
Message-ID: <289854.c2096521742@nixpkgs.nixlore.dev>
In-Reply-To: <289854@nixpkgs.nixlore.dev>
References: <289854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289854#issuecomment-2096521742
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, Hydra is building the texdoc containers successfully, but they do not make it to the binary cache, which was the entire point of this PR!

As may be expected, this caused a similar symptom described in https://github.com/NixOS/infra/issues/309 again...

@xworld21 Do you have any more specific references I can link to on this problem? I've send the TUNA people a link to this PR comment for now.
