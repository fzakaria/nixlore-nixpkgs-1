From: "hamsolo42" <hamsolo42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama when specifying acceleration as rocm
Date: Tue, 19 Mar 2024 02:37:50 +0000
Message-ID: <297081.c2005642135@nixpkgs.nixlore.dev>
In-Reply-To: <297081@nixpkgs.nixlore.dev>
References: <297081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297081#issuecomment-2005642135
X-GitHub-Login: hamsolo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think ollama needs rocm 6.0 :-(, referencing this comment in the pull request https://github.com/NixOS/nixpkgs/pull/296309
