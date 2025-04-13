From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce stub-ld build time closure
Date: Sun, 13 Apr 2025 15:15:11 +0000
Message-ID: <373776.c2799992391@nixpkgs.nixlore.dev>
In-Reply-To: <373776@nixpkgs.nixlore.dev>
References: <373776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373776#issuecomment-2799992391
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I'm inclined to just revert the whole stub-ld thing (say, disable it by default).  In my eyes the value is very very small, and all the issues it brings...  and noone is fixing this for months.  So I say: let's revert and feel free to reintroduce it later **with these problems addressed**.
