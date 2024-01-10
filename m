From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] apptainer: unbreak --nv
Date: Wed, 10 Jan 2024 17:47:26 +0000
Message-ID: <279235.c1885334460@nixpkgs.nixlore.dev>
In-Reply-To: <279235@nixpkgs.nixlore.dev>
References: <279235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279235#issuecomment-1885334460
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is bad scoping. I split out the apptainer chnages into https://github.com/NixOS/nixpkgs/pull/280076. I'll see if I have the bandwidth for libnvidia-docker (as I mentioned, I fail to retrieve any logs from the runtime and I'm not familiar with the ecosystem)
