From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Thu, 02 Jan 2025 00:02:02 +0000
Message-ID: <367695.c2567190286@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2567190286
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bruh I got OOM even when turning off -parallel-jobs and compiling with 12 jobs on a 64GB RAM machine 😭

Oh no :c

Still haven't had any workable ideas for allowing us to build separate derivations per offload arch and merge them after as workaround for single huge builds.
