From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: Web Crypto API fails to execute on Darwin
Date: Mon, 31 Mar 2025 13:08:30 +0000
Message-ID: <394029.c2766178316@nixpkgs.nixlore.dev>
In-Reply-To: <394029@nixpkgs.nixlore.dev>
References: <394029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394029#issuecomment-2766178316
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPD: nevermind, I think I can reproduce it. I haven't noticed it before because I actually used the `firefox-unwrapped` build till now. (The wrapped derivation is relatively new and I forgot to switch to it for my primary config.) I will take a look later, thanks for the report. In the meantime, please use `firefox-unwrapped`.
