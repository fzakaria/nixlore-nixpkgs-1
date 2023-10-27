From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-bin_latest: 7.4.1 -> 7.5.1, improve inclusion of noto fonts
Date: Fri, 27 Oct 2023 13:22:17 +0000
Message-ID: <262126.c1782908998@nixpkgs.nixlore.dev>
In-Reply-To: <262126@nixpkgs.nixlore.dev>
References: <262126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262126#issuecomment-1782908998
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we also implement something like https://github.com/NixOS/nixpkgs/pull/259216 to un-vendor libcef? I can't think of any reason why OnlyOffice would need its own version, and it will improve security and space usage.
