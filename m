From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor: undefined variable 'flatten'
Date: Wed, 01 Jan 2025 10:10:09 +0000
Message-ID: <369847.c2566941143@nixpkgs.nixlore.dev>
In-Reply-To: <369847@nixpkgs.nixlore.dev>
References: <369847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369847#issuecomment-2566941143
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it was this commit : https://github.com/NixOS/nixpkgs/commit/a5b40fbc8b28da578a691a87325e2ac557da5a67#diff-88122b01c3f5098b2d800a5e2a50c8a715a6c95caa23c6cb6f1b87882f1c9d17L10 flatten is in lib and not in builtins

https://noogle.dev/f/lib/flatten
