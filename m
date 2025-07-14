From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libxml2: split to multiple versions, init libxml2_13, add patch for 5 CVEs
Date: Mon, 14 Jul 2025 08:28:34 +0000
Message-ID: <421740.c3068379192@nixpkgs.nixlore.dev>
In-Reply-To: <421740@nixpkgs.nixlore.dev>
References: <421740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421740#issuecomment-3068379192
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't familiar with the history of libxml, I was thinking that the whole package name is `libxml2` and that had a version `2.13.8`, but turns out that repo only had versions starting with `2`, so that refers to the same number. I'll rename it to `libxml2_13`, it makes more sense now, thanks!
