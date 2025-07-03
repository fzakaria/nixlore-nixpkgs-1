From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rundeck-cli: replace `jdk` with `jre11_minimal_headless`
Date: Thu, 03 Jul 2025 18:05:53 +0000
Message-ID: <422077.c3033120920@nixpkgs.nixlore.dev>
In-Reply-To: <422077@nixpkgs.nixlore.dev>
References: <422077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422077#issuecomment-3033120920
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My question is: Do you think it is OK to switch from a JDK to a JRE? It makes a significant difference when bundling the app in a container. (570MB -> 70MB)

Hi,

To be honest, this is also my question. I understand the importance of your PR, but I don't want to risk problems with the application.
Even if it's just a simple click, have you tested its use in your environment?
Another point that bothers me is Java. I know it won't necessarily stop launching an app with which it isn't fully functional and could simply cause crashes or unexpected behavior.
That's what I want to avoid.
Otherwise, the idea behind your PR seems good to me, but it requires testing.

Best Regards
