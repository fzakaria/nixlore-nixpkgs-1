From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.2.7 -> 8.0.2
Date: Tue, 01 Jul 2025 06:51:07 +0000
Message-ID: <403628.c3022122691@nixpkgs.nixlore.dev>
In-Reply-To: <403628@nixpkgs.nixlore.dev>
References: <403628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403628#issuecomment-3022122691
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the error logs it says something about not finding [fast_float](https://github.com/fastfloat/fast_float) which is available in nixpkgs.
Maybe it needs it in the nativeBuildInputs/buildInputs. Someone with a darwin machine should test this theory to see if it's any good.
