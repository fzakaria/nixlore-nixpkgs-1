From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] intel-oneapi.{base,hpc}kit: init at 2025.2.0.592, 2025.2.0.575
Date: Sun, 13 Jul 2025 22:50:42 +0000
Message-ID: <424900.c3067358707@nixpkgs.nixlore.dev>
In-Reply-To: <424900@nixpkgs.nixlore.dev>
References: <424900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424900#issuecomment-3067358707
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `libffi_3_2_1` package currently makes the vet fail, but as it's consistent with `libffi_3_3` this way I think it's probably better to keep it as is
