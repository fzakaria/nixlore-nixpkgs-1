From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.3.1
Date: Fri, 03 Jan 2025 12:30:37 +0000
Message-ID: <354855.c2569152854@nixpkgs.nixlore.dev>
In-Reply-To: <354855@nixpkgs.nixlore.dev>
References: <354855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354855#issuecomment-2569152854
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `fdopen` was removed in https://github.com/Kitware/VTK/commit/5a568a68d734c37e688133c869892245b5e1d170, if we don't patch zlib as in https://github.com/NixOS/nixpkgs/commit/94d28175ff761adc44d6f680b0070d36ba89b628, we'll have to bump to 9.4.0+.
