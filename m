From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 7.0.20 -> 7.0.22
Date: Mon, 28 Oct 2024 12:08:05 +0000
Message-ID: <350707.c2441405327@nixpkgs.nixlore.dev>
In-Reply-To: <350707@nixpkgs.nixlore.dev>
References: <350707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350707#issuecomment-2441405327
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is virtualboxKvm an unimportant package that we're OK with breaking? Because this PR breaks it, and now I wonder whether the [backport to stable](https://github.com/NixOS/nixpkgs/pull/351261) should wait until virtualboxKvm is fixed, or not?
