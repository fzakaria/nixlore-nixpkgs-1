From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pkl
Date: Wed, 07 Feb 2024 04:40:58 +0000
Message-ID: <286104.c1931270724@nixpkgs.nixlore.dev>
In-Reply-To: <286104@nixpkgs.nixlore.dev>
References: <286104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286104#issuecomment-1931270724
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, I hit a roadblock I'm not being able to solve...

![image](https://github.com/NixOS/nixpkgs/assets/5376043/60fdb751-e454-4aea-8f97-a8c946a5c309)

It fails to find a dependency. However, this dependency *is* being downloaded by the deps step. The issues seems that, for some reason, this pkl-cli subproject in gradle refuses to use the local repository and only its default, whatever it is. Thus, it never looks up in deps. I'm not sure how to fix it.
