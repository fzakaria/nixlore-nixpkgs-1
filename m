From: "abiriadev" <abiriadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-linguist: gem extension build warnings
Date: Thu, 07 Aug 2025 22:28:36 +0000
Message-ID: <425375.c3166026370@nixpkgs.nixlore.dev>
In-Reply-To: <425375@nixpkgs.nixlore.dev>
References: <425375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425375#issuecomment-3166026370
X-GitHub-Login: abiriadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out to be an issue related to Ruby and `bundle` version, which is not shipped to `nixpkgs-unstable` as of now. See #416427 and #400243 for more information.
