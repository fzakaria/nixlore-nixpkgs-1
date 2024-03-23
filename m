From: "miyoku157" <miyoku157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm Wayland resolution problem on multiple screen with different resolution
Date: Sat, 23 Mar 2024 13:56:47 +0000
Message-ID: <294260.c2016502464@nixpkgs.nixlore.dev>
In-Reply-To: <294260@nixpkgs.nixlore.dev>
References: <294260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294260#issuecomment-2016502464
X-GitHub-Login: miyoku157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, i try again today and it's still not working for me.
I upgraded my flake to use kwin to test, kwin work but i can't figured how to customize the background or setup. Even through theme like "breeze" for example
Even though the problem is still present if i use Weston 
Also, another thing i've noticed (But maybe unrelated) is that the config:
`autoNumlock=true;`
Doesn't work anymore, at boot it's never ON.
