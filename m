From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-vkcapture: install 32bit wrapper
Date: Fri, 21 Jun 2024 22:51:48 +0000
Message-ID: <321493.c2183556774@nixpkgs.nixlore.dev>
In-Reply-To: <321493@nixpkgs.nixlore.dev>
References: <321493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321493#issuecomment-2183556774
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The non-gamecapture 32bit links are now simply symlinks to gamecapture32 and don't print warnings to gamecapture but anything other than that would be unreasonably complex.
