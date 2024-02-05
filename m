From: "gngram" <gngram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetragon: init at 0.11.0
Date: Mon, 05 Feb 2024 07:10:10 +0000
Message-ID: <286147.c1926352425@nixpkgs.nixlore.dev>
In-Reply-To: <286147@nixpkgs.nixlore.dev>
References: <286147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286147#issuecomment-1926352425
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the valuable input. I used following command to run tetragon as suggested by  
https://tetragon.io/docs/contribution-guide/development-setup/#run-tetragon

`sudo tetragon --bpf-lib /nix/store/had9684wa3k5j23vfypjsjap5xzb0r2r-tetragon-0.11.0/lib/tetragon/bpf/`

In the amended commit I substituted default library path with the nix store path in the Tetragon source code.
Now it will run without specifying bpf library path. To run this sudo privilege is required.
