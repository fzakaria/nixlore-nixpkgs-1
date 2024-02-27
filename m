From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glibc: 2.38-44 -> 2.39-5
Date: Tue, 27 Feb 2024 23:07:56 +0000
Message-ID: <287594.c1967876667@nixpkgs.nixlore.dev>
In-Reply-To: <287594@nixpkgs.nixlore.dev>
References: <287594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287594#issuecomment-1967876667
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, see #285042. 2.4.5 seems to fix it for me, and the suggested patch un-breaks 32bit.
