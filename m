From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.clion: Add .NET SDK for ReSharper engine
Date: Sat, 20 Apr 2024 12:55:51 +0000
Message-ID: <304266.c2067665251@nixpkgs.nixlore.dev>
In-Reply-To: <304266@nixpkgs.nixlore.dev>
References: <304266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304266#issuecomment-2067665251
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be honest, I don't know how to test whether the new ReShaper engine works. Could you please tell me how to verify it.

Enable it and look for some of the changes [here](https://www.jetbrains.com/help/clion/clion-nova-introduction.html). Enabling it without this PR will result in crashes, though.
