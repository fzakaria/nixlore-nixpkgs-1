From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] just: fix cross-compilation
Date: Thu, 24 Oct 2024 21:46:17 +0000
Message-ID: <351032.r2393759181@nixpkgs.nixlore.dev>
In-Reply-To: <351032@nixpkgs.nixlore.dev>
References: <351032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351032#pullrequestreview-2393759181
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An easier and more portable approach would probably be to just copy the documentation from buildPackages.just when cross compiling.
