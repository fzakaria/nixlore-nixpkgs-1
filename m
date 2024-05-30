From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] buildLinux: allow changing the pname
Date: Thu, 30 May 2024 15:57:49 +0000
Message-ID: <315701.c2140050584@nixpkgs.nixlore.dev>
In-Reply-To: <315701@nixpkgs.nixlore.dev>
References: <315701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315701#issuecomment-2140050584
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kernel updates usually contain important security and bug fixes while this one is purely cosmetic. Every kernel change is also + a couple dozen MiB in every user's /boot/ which is usually quite space restricted.
