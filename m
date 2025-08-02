From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-builder: optimize - reduce execve calls when sourcing
Date: Sat, 02 Aug 2025 14:23:57 +0000
Message-ID: <417132.c3146536886@nixpkgs.nixlore.dev>
In-Reply-To: <417132@nixpkgs.nixlore.dev>
References: <417132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417132#issuecomment-3146536886
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok yeah, @philiptaron @DavHau the code before the patch had an `|| true` on the export block. Why was that removed? (And why doesn't this fail in whatever other case?)

Edit: It exists since 2015 https://github.com/NixOS/nixpkgs/blob/774f74b8757d6c9809825d3c14fbe313db1378cf/pkgs/stdenv/generic/setup.sh#L453
