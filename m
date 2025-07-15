From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lisp-modules: import quicklisp dist 2025-06-22
Date: Tue, 15 Jul 2025 17:52:54 +0000
Message-ID: <424897.c3074693035@nixpkgs.nixlore.dev>
In-Reply-To: <424897@nixpkgs.nixlore.dev>
References: <424897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424897#issuecomment-3074693035
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, after the bump, for `sbcl` on `x86_64-linux` (assuming I did not make a mistake shuffling the build logs):

56 packages stopped failing to build: [err_master.csv](https://github.com/user-attachments/files/21239741/err_master.csv)
51 packages started failing to build: [err_staging.csv](https://github.com/user-attachments/files/21239702/err_staging.csv)
595 packages still fail to build:  [err_shared.csv](https://github.com/user-attachments/files/21239686/err_shared.csv)

Except the `april*` and `weblocks*` packages, the other new failures are also new packages. So, now I'm trying to find out why those first two started failing.
