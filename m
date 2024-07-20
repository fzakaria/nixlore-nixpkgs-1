From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysolfc: 2.21.0 -> 3.0.0
Date: Sat, 20 Jul 2024 23:16:57 +0000
Message-ID: <323445.c2241329351@nixpkgs.nixlore.dev>
In-Reply-To: <323445@nixpkgs.nixlore.dev>
References: <323445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323445#issuecomment-2241329351
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is broken due to the switch from python311 to python312, where pycotap is broken:
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python312Packages.pycotap.x86_64-linux
![image](https://github.com/user-attachments/assets/52cdc9ce-bcb3-4022-8364-db3abb579ac7)
