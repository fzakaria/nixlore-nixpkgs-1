From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Fri, 27 Jun 2025 16:57:06 +0000
Message-ID: <404663.c3013757026@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-3013757026
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add my 2 cents as a consumer of this package, I was *very* confused when I got hit by the "unfree" license, and it took a bit of scavenging to find this issue. A `lib.licenses.illegal` (or perhaps something a little less provocative? Wouldn't want any undue hostility from upstream maintainers targeted at Nix) would certainly come in helpful. As it stands now, getting an "unfree" error only to look up the license to find GPL is quite confusing.
