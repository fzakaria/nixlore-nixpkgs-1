From: "tomjnixon" <tomjnixon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencamlib: init at 2023.01.11, and use in freecad
Date: Sun, 20 Apr 2025 02:20:49 +0000
Message-ID: <400063.c2816953100@nixpkgs.nixlore.dev>
In-Reply-To: <400063@nixpkgs.nixlore.dev>
References: <400063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400063#issuecomment-2816953100
X-GitHub-Login: tomjnixon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found the debian package metadata, which marks it as LGPL 2.1 plus, so let's go with that:

https://github.com/aewallin/opencamlib/blob/2023.01.11/src/deb/debian_copyright.txt

I'll fix it tomorow.

> Here is a list of exectable under $out/bin

This looks like the output of a different package; i guess it was intended for #400133.
