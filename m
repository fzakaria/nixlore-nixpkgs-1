From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: split release-checks into a separate job
Date: Wed, 17 Apr 2024 07:01:40 +0000
Message-ID: <304730.c2060521411@nixpkgs.nixlore.dev>
In-Reply-To: <304730@nixpkgs.nixlore.dev>
References: <304730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304730#issuecomment-2060521411
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only down-side I see is the increased risk that these RAM-heavy jobs will run at once on the same machine.

EDIT: causing almost-idle CPUs (we use `--max-jobs 2` typically) and possibly even insufficient RAM.
