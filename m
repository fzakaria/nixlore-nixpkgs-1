From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] perlPackages: unbreak packages that no longer seem to be broken
Date: Tue, 13 May 2025 20:38:21 +0000
Message-ID: <406708.c2877884898@nixpkgs.nixlore.dev>
In-Reply-To: <406708@nixpkgs.nixlore.dev>
References: <406708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406708#issuecomment-2877884898
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's try this. (I'll try 5 at a time.)

@ofborg build perlPackages.SysVirt perlPackages.AlienLibGumbo perlPackages.TextIconv perlPackages.MaxMindDBReaderXS perlPackages.HTMLEscape
