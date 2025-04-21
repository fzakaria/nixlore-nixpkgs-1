From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: patch out advertisement in --help message
Date: Mon, 21 Apr 2025 07:41:34 +0000
Message-ID: <400183.c2817856933@nixpkgs.nixlore.dev>
In-Reply-To: <400183@nixpkgs.nixlore.dev>
References: <400183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400183#issuecomment-2817856933
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what we are trying to balance. Why does it matter how "intrusive" it is? If I asked every single user of nixpkgs, "do you want this package with the ad, or without the ad?", the answer is without the ad. It's a three-line patch, likely easier to maintain than many other patches that are regularly done in nixpkgs. What's the holdup?
