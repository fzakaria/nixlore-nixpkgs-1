From: "AmazinAxel" <AmazinAxel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasticity: fix build
Date: Mon, 24 Feb 2025 17:59:04 +0000
Message-ID: <384389.c2679245874@nixpkgs.nixlore.dev>
In-Reply-To: <384389@nixpkgs.nixlore.dev>
References: <384389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384389#issuecomment-2679245874
X-GitHub-Login: AmazinAxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it doesn't have a report on failure? Or you can use tree -a ./result to check for links I guess

It does have an error for each of the broken symlinks but I don't know what to do with that information. We could simply delete those symlinks but I don't know if that's the best course of action. For now to fix the build error, we can just skip the hook. If you think we should delete the symlinks instead I can make a new PR or update this PR
Relevant comment: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2646337510
