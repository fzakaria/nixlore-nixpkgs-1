From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.darwin: bootstrap darwin using updated tools
Date: Fri, 29 Mar 2024 16:35:32 +0000
Message-ID: <295558.c2027463404@nixpkgs.nixlore.dev>
In-Reply-To: <295558@nixpkgs.nixlore.dev>
References: <295558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295558#issuecomment-2027463404
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reverting due to xz vulnerability included in the tools.
 https://www.openwall.com/lists/oss-security/2024/03/29/4
