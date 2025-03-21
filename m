From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server: copilot-language-server fails to lauch
Date: Fri, 21 Mar 2025 14:01:35 +0000
Message-ID: <391730.c2743460244@nixpkgs.nixlore.dev>
In-Reply-To: <391730@nixpkgs.nixlore.dev>
References: <391730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391730#issuecomment-2743460244
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@arunoruto](https://github.com/arunoruto) seems to be in a better shape.

I am not sure about that. It seems like the `autoPatchelfHook` breaks the binary in an unexpected way... I am not familiar with it, and the issue isn't really reproducible on my end (the linking issue).

Let's wait if some other folks have a similar problem and report their findings.
