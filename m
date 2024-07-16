From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_27: 27.0.1 -> 27.0
Date: Tue, 16 Jul 2024 20:53:27 +0000
Message-ID: <327631.c2231809752@nixpkgs.nixlore.dev>
In-Reply-To: <327631@nixpkgs.nixlore.dev>
References: <327631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327631#issuecomment-2231809752
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, I dropped the erlang 25 change, updated to a single commit that I _believe_ follows the contributing guidelines (I've never done a revert). If anyone has any thoughts on why this would fail **only** on Linux I would love to hear it.

I was able to make 27.0.1 compile by leaving the glue code in place but I was trying to remove it with PRs submitted to OTP. I'll try to do some more debugging soon.
