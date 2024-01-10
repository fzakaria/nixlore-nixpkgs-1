From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apptainer: unbreak --nv (userns+nvliblist.conf variant)
Date: Wed, 10 Jan 2024 20:49:02 +0000
Message-ID: <280076.c1885708642@nixpkgs.nixlore.dev>
In-Reply-To: <280076@nixpkgs.nixlore.dev>
References: <280076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280076#issuecomment-1885708642
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg didn't exactly "fail", it just silently skipped both image-saxpy and image-hello-cowsay: https://logs.ofborg.org/?key=nixos/nixpkgs.280076&attempt_id=61daa35f-9362-45c7-bdcd-71d8855ddda4

Moving the attribute out of tests, waiting for ofborg, and merging
