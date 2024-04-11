From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.11.0 -> 3.12.1
Date: Thu, 11 Apr 2024 07:21:46 +0000
Message-ID: <300343.c2049073798@nixpkgs.nixlore.dev>
In-Reply-To: <300343@nixpkgs.nixlore.dev>
References: <300343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300343#issuecomment-2049073798
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like `nixosTests.akkoma-confined` is still broken (`nixosTests.akkoma` succeeds now)

The tests both passed successfully on my local machine (Linux x86-64, commit ID `f8b9215e`).

If I run the confined test repeatedly, it consistently fails the first time but succeeds on the second try.
