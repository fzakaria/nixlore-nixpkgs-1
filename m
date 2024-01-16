From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: necessity of `meta.mainProgram`
Date: Tue, 16 Jan 2024 09:21:28 +0000
Message-ID: <281276.c1893353578@nixpkgs.nixlore.dev>
In-Reply-To: <281276@nixpkgs.nixlore.dev>
References: <281276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281276#issuecomment-1893353578
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (The inverse question would be, are packages required to set meta.mainProgram when the attribute name in Nixpkgs is the same as the main binary name? If so, this requirement should be clearly documented in the above README.)

meta.mainProgram should be set explicitly when it makes sense. Since 23.11 accesssing `meta.mainProgram` raises a warning if it wasn't set explicitly.
