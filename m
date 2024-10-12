From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mdeditor: patch out polyfill.io usage, bump KaTeX
Date: Sat, 12 Oct 2024 03:57:10 +0000
Message-ID: <347565.c2408339996@nixpkgs.nixlore.dev>
In-Reply-To: <347565@nixpkgs.nixlore.dev>
References: <347565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347565#issuecomment-2408339996
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've copied the patch in-tree. I had to bump KaTeX, since the CSS wasn't available in the NPM package (that jsdelivr uses) until a later version (I picked 0.7.1, since that was the latest that retained backwards compatibility with 0.3.0).
