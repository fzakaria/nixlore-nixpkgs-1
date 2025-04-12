From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.httpx: unset SSL_CERT_FILE in hook
Date: Sat, 12 Apr 2025 10:10:36 +0000
Message-ID: <395400.c2798770949@nixpkgs.nixlore.dev>
In-Reply-To: <395400@nixpkgs.nixlore.dev>
References: <395400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395400#issuecomment-2798770949
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure on the implications of unsetting this. It's probably there for a reason to fix other things. @timbertson, what's your thoughts on this?
