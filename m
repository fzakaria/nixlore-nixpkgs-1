From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel_6: 6.4.0 -> 6.5.0
Date: Thu, 11 Apr 2024 09:07:54 +0000
Message-ID: <283480.c2049254724@nixpkgs.nixlore.dev>
In-Reply-To: <283480@nixpkgs.nixlore.dev>
References: <283480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283480#issuecomment-2049254724
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uri-canva I think this is basically ready-for review, despite there being multiple problems:

1. tests fail on darwin x86_64 and aarch64 but...
2. tests seem to pass with my debugging change (so I would want to keep it but reword it) except that...
3. currently darwin aarch64 builds (in general? I have another PR with the same problem) do not run and ...
4. when I update the fixed hashes for dependent packages CI for darwin will fail because of this [issue](https://github.com/NixOS/nixpkgs/issues/294725)
