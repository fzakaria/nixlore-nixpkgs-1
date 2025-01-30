From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpi: Silent crashing on for multi-node jobs since NixOS-24.11
Date: Thu, 30 Jan 2025 08:54:34 +0000
Message-ID: <377616.c2623883375@nixpkgs.nixlore.dev>
In-Reply-To: <377616@nixpkgs.nixlore.dev>
References: <377616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377616#issuecomment-2623883375
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you find out that funny argument?

Digging through the manuals:
https://docs.open-mpi.org/en/v5.0.x/mca.html#command-line-parameters
https://docs.prrte.org/en/latest/index.html#pmix-reference-runtime-environment-prrte-prte-ver
https://docs.openpmix.org/en/latest/mca.html

and the commands: ompi_info, prrte_info, and pmix_info, which tell you which modules are present.
