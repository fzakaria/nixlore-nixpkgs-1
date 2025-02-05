From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInLinuxVM: fix simple build
Date: Wed, 05 Feb 2025 13:59:21 +0000
Message-ID: <378580.c2636930107@nixpkgs.nixlore.dev>
In-Reply-To: <378580@nixpkgs.nixlore.dev>
References: <378580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378580#issuecomment-2636930107
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest removing `amazonImageZfs` at least. I am not maintaining it. And seems nobody else is either.   We need to keep `.amazonImage` for the time being though
