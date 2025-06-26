From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strictdoc: 0.0.58 -> 0.9.1
Date: Thu, 26 Jun 2025 07:54:28 +0000
Message-ID: <418354.c3007547900@nixpkgs.nixlore.dev>
In-Reply-To: <418354@nixpkgs.nixlore.dev>
References: <418354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418354#issuecomment-3007547900
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks updating the package! 

The license stuff is annoying. I [asked](https://github.com/mettta/html2pdf4doc_python/issues/40#issuecomment-2995584689) upstream to make `html2pdf4doc` Apache 2.0 without restrictions, but so far they have not responded.

In the interim, I appreciate your solution of marking it `unfree` and overriding the license in the `strictdoc` package. It precisely implements upstream's current wording... @emilazy how do you feel about that solution?
