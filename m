From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Canonical way to build a Python package that uses Bazel?
Date: Tue, 17 Dec 2024 01:35:49 +0000
Message-ID: <360331.c2547313108@nixpkgs.nixlore.dev>
In-Reply-To: <360331@nixpkgs.nixlore.dev>
References: <360331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360331#issuecomment-2547313108
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the Bazel build outputs a wheel, that is probably the best way to do it without knowing more specific info about the package.
