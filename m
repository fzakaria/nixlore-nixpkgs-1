From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: patchelf libraries missing libR.so
Date: Fri, 08 Nov 2024 05:56:55 +0000
Message-ID: <354392.r2422764072@nixpkgs.nixlore.dev>
In-Reply-To: <354392@nixpkgs.nixlore.dev>
References: <354392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354392#pullrequestreview-2422764072
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This will break on darwin where the `.so` files don't exist, searching for them with `find` would be better and more robust in future if more libraries are added. I don't know much about `.dylib` on darwin, do these need patching too?
