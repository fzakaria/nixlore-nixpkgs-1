From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: refactor dependencies more
Date: Fri, 02 May 2025 20:11:31 +0000
Message-ID: <403707.c2848028622@nixpkgs.nixlore.dev>
In-Reply-To: <403707@nixpkgs.nixlore.dev>
References: <403707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403707#issuecomment-2848028622
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure this package actually needs the pcre dependecy? While working on #356387 I've learned that many packages depend on pcre for no reason.
> 
> For this package specifically there's no mention of pcre in the entire upstream codebase or in the build output of this package. Nor does the Fedora package contain it while building (I like to use it as backup reference material)

I was removing it because I also didn't see it mentioned, but only kept it because the build log warning about `glib-2.0` requiring it. 

>Package 'libpcre2-8', required by 'glib-2.0', not found
fastfetch> Package libpcre2-8 was not found in the pkg-config search path.
fastfetch> Perhaps you should add the directory containing `libpcre2-8.pc'
