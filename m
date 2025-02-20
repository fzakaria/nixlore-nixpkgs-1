From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {kmscon,libtsm}: bump revision to latest
Date: Thu, 20 Feb 2025 14:53:08 +0000
Message-ID: <383631.c2671735509@nixpkgs.nixlore.dev>
In-Reply-To: <383631@nixpkgs.nixlore.dev>
References: <383631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383631#issuecomment-2671735509
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured it out. There's a commit that adds login session tracking.

I do not know what it's for, but it causes tons of lag when I use it on my config
