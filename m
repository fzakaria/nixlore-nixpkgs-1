From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.librosa on aarch64-linux
Date: Fri, 14 Feb 2025 20:20:06 +0000
Message-ID: <381577.c2660191315@nixpkgs.nixlore.dev>
In-Reply-To: <381577@nixpkgs.nixlore.dev>
References: <381577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381577#issuecomment-2660191315
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that this has something to do with numpy being updated to v2.x.x, while librosa explicitly declares a dependency on numpy v1:

https://github.com/librosa/librosa/blame/3f88620f36d6726c3b656e8264828799ea7fa8fe/setup.cfg#L68
