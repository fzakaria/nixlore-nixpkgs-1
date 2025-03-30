From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netatalk: cannot create afp files
Date: Sun, 30 Mar 2025 08:22:09 +0000
Message-ID: <389617.c2764446557@nixpkgs.nixlore.dev>
In-Reply-To: <389617@nixpkgs.nixlore.dev>
References: <389617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389617#issuecomment-2764446557
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and this is when things broke: https://github.com/NixOS/nixpkgs/commit/24652f6279e3b291351e3a71b2f6058d26e6a518
@erichelgeson any suggestions? 3.1.19 was still working for me... It seems that there was a patch in place  to localstatedir `001-omit-localstatedir-creation.patch`, that might have been of relevance here.
