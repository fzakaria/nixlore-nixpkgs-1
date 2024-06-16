From: "414owen" <414owen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_12.compiler-rt: fix symlink conflict on darwin
Date: Sun, 16 Jun 2024 11:10:22 +0000
Message-ID: <320106.c2171440627@nixpkgs.nixlore.dev>
In-Reply-To: <320106@nixpkgs.nixlore.dev>
References: <320106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320106#issuecomment-2171440627
X-GitHub-Login: 414owen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually the reason I didn't have an `optional` clause initially, is that I can't say that this case is *never* hit on linux. Hydra doesn't seem to have any problems on darwin *or* linux (although I haven't dug through the build history).
