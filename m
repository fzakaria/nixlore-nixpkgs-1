From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PAM Password quality] change password allowed using wrong credentials
Date: Wed, 03 Jul 2024 12:48:48 +0000
Message-ID: <287420.c2206000722@nixpkgs.nixlore.dev>
In-Reply-To: <287420@nixpkgs.nixlore.dev>
References: <287420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287420#issuecomment-2206000722
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess was kinda random, making comparisons to my Arch box and some man pages of PAM. In my testing, I got to override that `sufficient` with *`required`*  - which lead to a different error.
