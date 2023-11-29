From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter local development issues
Date: Wed, 29 Nov 2023 22:22:09 +0000
Message-ID: <271042.c1832794363@nixpkgs.nixlore.dev>
In-Reply-To: <271042@nixpkgs.nixlore.dev>
References: <271042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271042#issuecomment-1832794363
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are you using `flutter-unwrapped`? The wrapper is necessary for many things, especially Linux desktop support.
