From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: introduce and use lib.packagesFromDirectoryRecursive
Date: Tue, 06 May 2025 17:10:42 +0000
Message-ID: <404686.c2855333904@nixpkgs.nixlore.dev>
In-Reply-To: <404686@nixpkgs.nixlore.dev>
References: <404686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404686#issuecomment-2855333904
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conceptually makes sense. AFAICT this practically only affects the hooks and the stdenv right now, as everything else is generated from JSONs. I'm once again regretting we don't yet have a tool to track&compare snapshots of the attribute tree...

I need to finish smth else before I have a more thorough look, but let's aim to merge by tomorrow?
