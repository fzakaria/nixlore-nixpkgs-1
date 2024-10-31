From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: telegram-desktop on darwin
Date: Thu, 31 Oct 2024 13:20:07 +0000
Message-ID: <349148.c2449827999@nixpkgs.nixlore.dev>
In-Reply-To: <349148@nixpkgs.nixlore.dev>
References: <349148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349148#issuecomment-2449827999
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kernald a new apple SDK is coming to master branch in several weeks, which addresses the error for telegram at least. The problem for telegram is that there's another breakage related to c++ libraries incompatibility (?) in the new stdlib hidden behind the SDK one. I hope your issue with mkvtoolnix will go away with just the SDK bump.
