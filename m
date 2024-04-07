From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: reference 32-bit binaries only if multiArch
Date: Sun, 07 Apr 2024 15:46:31 +0000
Message-ID: <302172.c2041511097@nixpkgs.nixlore.dev>
In-Reply-To: <302172@nixpkgs.nixlore.dev>
References: <302172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302172#issuecomment-2041511097
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reworked a bit to remove the redundant test and confusing duplicate `multiArch`.
