From: "geekodour" <geekodour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Sun, 28 Jul 2024 11:40:16 +0000
Message-ID: <322400.c2254486728@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2254486728
X-GitHub-Login: geekodour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for quick reply @ereslibre ! I am trying use nixos+nomad+docker+nvidia: mentioned in details here: https://github.com/hashicorp/nomad/issues/24990 and I am a bit unclear if CDI is ~forward~ backward compatible with these orchestration tools(nomad/k8s) or we still need to keep supporting non-cdi ways, which as mentioned above gets broken when using cdi.

Apologies for dumping in a lot of questions in a separate issue, just got confused!
