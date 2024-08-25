From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Enable CURL so llvm-symbolizer supports debuginfod lookups
Date: Sun, 25 Aug 2024 02:47:35 +0000
Message-ID: <336550.c2308630910@nixpkgs.nixlore.dev>
In-Reply-To: <336550@nixpkgs.nixlore.dev>
References: <336550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336550#issuecomment-2308630910
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I understand, debuginfod only supports ELF, making it of limited use on Darwin. This should probably be conditional on not Darwin.
