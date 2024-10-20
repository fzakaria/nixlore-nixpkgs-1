From: "ovitus" <ovitus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.insightface
Date: Sun, 20 Oct 2024 11:44:33 +0000
Message-ID: <349896.c2424875392@nixpkgs.nixlore.dev>
In-Reply-To: <349896@nixpkgs.nixlore.dev>
References: <349896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349896#issuecomment-2424875392
X-GitHub-Login: ovitus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might've been because I have CUDA support enabled in my system config and that's what's broken in the MXNet package.
