From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] test-driver: Parallelize OCR
Date: Wed, 02 Jul 2025 09:23:10 +0000
Message-ID: <421233.r2978415535@nixpkgs.nixlore.dev>
In-Reply-To: <421233@nixpkgs.nixlore.dev>
References: <421233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421233#pullrequestreview-2978415535
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can't speak for the python details but the general idea of factoring out the OCR functionality into a separate module seems sound to me.

Enough tests pass now that you cannot reasonably test more without having it on master.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
