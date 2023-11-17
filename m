From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mupdf: fix darwin dylib
Date: Fri, 17 Nov 2023 02:16:10 +0000
Message-ID: <267998.c1815642816@nixpkgs.nixlore.dev>
In-Reply-To: <267998@nixpkgs.nixlore.dev>
References: <267998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267998#issuecomment-1815642816
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Will this go to staging? 

I'm inclined to apply it to master, because it only causes rebuilds on Darwin in which linking to mupdf is broken otherwise.
I've included the changes of the other PR.
