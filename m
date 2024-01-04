From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribus: 1.5.8 -> 1.6.0
Date: Thu, 04 Jan 2024 12:38:09 +0000
Message-ID: <278375.c1877031525@nixpkgs.nixlore.dev>
In-Reply-To: <278375@nixpkgs.nixlore.dev>
References: <278375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278375#issuecomment-1877031525
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the Darwin build doesn't work yet. How about you roll back the platform change and add Darwin support in a separate PR?

I have reverted. Everything should be fine now! I'll introduce another PR to try fixing this issue later.
