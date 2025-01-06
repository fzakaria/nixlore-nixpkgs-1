From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mono: fix build on gcc 14
Date: Mon, 06 Jan 2025 13:13:45 +0000
Message-ID: <370711.c2573087332@nixpkgs.nixlore.dev>
In-Reply-To: <370711@nixpkgs.nixlore.dev>
References: <370711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370711#issuecomment-2573087332
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realised gtk-sharp-2_0 is broken too.  It already had a similar fix, which was limited to clang, so I've opened it to GCC.

I'm going to try to fix mono4 (#371172) and mono5 (#371175) here as well.
