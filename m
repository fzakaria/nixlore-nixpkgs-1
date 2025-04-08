From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecryptfs-helper: remove package
Date: Tue, 08 Apr 2025 05:35:56 +0000
Message-ID: <389968.c2785273283@nixpkgs.nixlore.dev>
In-Reply-To: <389968@nixpkgs.nixlore.dev>
References: <389968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389968#issuecomment-2785273283
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the author of `ecryptfs-helper`, I suggest deleting it from unstable, and in fact removing ecryptfs support altogether as fscrypt is now the way to go for non-block level encryption.
