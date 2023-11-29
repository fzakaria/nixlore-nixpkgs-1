From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/slurm: use Type="simple" instead of "forking"
Date: Wed, 29 Nov 2023 22:43:40 +0000
Message-ID: <267936.c1832817413@nixpkgs.nixlore.dev>
In-Reply-To: <267936@nixpkgs.nixlore.dev>
References: <267936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267936#issuecomment-1832817413
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`23.11.0` is out, and [`Type=notify`](https://github.com/SchedMD/slurm/blob/c92b66a3285bd2aaa7a6adabfea1ed60c674fccd/etc/slurmctld.service.in#L8) with it. Should I just bump it and update the serviceConfigs?
