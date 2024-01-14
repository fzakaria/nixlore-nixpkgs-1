From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glamoroustoolkit: use system libgit2
Date: Sun, 14 Jan 2024 18:35:53 +0000
Message-ID: <280018.c1891035722@nixpkgs.nixlore.dev>
In-Reply-To: <280018@nixpkgs.nixlore.dev>
References: <280018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280018#issuecomment-1891035722
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My memory is that the reason libgit2 is packaged with Pharo is due to missing functionality in the OS version supplied with most distributions (primarily Ubuntu, I guess).  I haven't had any issues with the libgit2 supplied with NixOS, so let's try it.
