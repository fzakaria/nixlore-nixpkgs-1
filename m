From: "brenix" <brenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt - Failed to open file '/lib/modules/x.x.x/modules.alias'
Date: Sat, 03 Feb 2024 17:40:28 +0000
Message-ID: <285929.c1925410185@nixpkgs.nixlore.dev>
In-Reply-To: <285929@nixpkgs.nixlore.dev>
References: <285929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285929#issuecomment-1925410185
X-GitHub-Login: brenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had the same issue and substituting the string works for me as well. I've gone ahead and opened a [PR](https://github.com/NixOS/nixpkgs/pull/286112) with these changes
