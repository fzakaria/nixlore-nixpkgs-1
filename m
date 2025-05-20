From: "ezrizhu" <ezrizhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_wrangler_3.80.1_=E2=86=92_4.16.0?=
Date: Tue, 20 May 2025 23:54:57 +0000
Message-ID: <409155.c2896084265@nixpkgs.nixlore.dev>
In-Reply-To: <409155@nixpkgs.nixlore.dev>
References: <409155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409155#issuecomment-2896084265
X-GitHub-Login: ezrizhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and RE: #377334's node not found error, I believe that's because wrangler wants pnpm 9.12.0, and the pnpm builder is using 9.15.9, and so our pnpm doesn't have the binary for the pnpm version that wrangler's package.json wants.
