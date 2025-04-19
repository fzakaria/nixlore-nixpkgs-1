From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vgmstream: Various improvements
Date: Sat, 19 Apr 2025 05:51:53 +0000
Message-ID: <399389.c2816555912@nixpkgs.nixlore.dev>
In-Reply-To: <399389@nixpkgs.nixlore.dev>
References: <399389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399389#issuecomment-2816555912
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah yeah this is an autotools problem, i think this isn't running autoreconf on celt?
