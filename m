From: "Necropaw" <Necropaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Fri, 11 Oct 2024 06:30:23 +0000
Message-ID: <302959.c2406642258@nixpkgs.nixlore.dev>
In-Reply-To: <302959@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#issuecomment-2406642258
X-GitHub-Login: Necropaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stv0g https://github.com/NixOS/nixpkgs/commit/89eb8c6af54338c4f8acb0372485ef7085b9d811 also rewrites the shebang and results (on my system) in the first line in `ethercatctl`:
```
#!/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/nix/store/vg4vfjx3iigcp9d762ciqkjibz3hgfq1-iproute2-6.10.0/bin/bash
```
