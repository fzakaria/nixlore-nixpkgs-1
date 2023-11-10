From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webmacs: use GCC instead of clang
Date: Fri, 10 Nov 2023 13:52:02 +0000
Message-ID: <266668.c1805768753@nixpkgs.nixlore.dev>
In-Reply-To: <266668@nixpkgs.nixlore.dev>
References: <266668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266668#issuecomment-1805768753
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did try to run it, but it crashes when Qt WebEngine tries to mmap ICU data. I don’t know if that’s related to my running macOS 14.1 or some other issue. Regardless, fixing Qt WebEngine is out of scope for fixing this build.
