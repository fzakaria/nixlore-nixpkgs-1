From: "code-asher" <code-asher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.19.1 -> 4.22.1
Date: Fri, 15 Mar 2024 20:33:19 +0000
Message-ID: <296105.c2000403445@nixpkgs.nixlore.dev>
In-Reply-To: <296105@nixpkgs.nixlore.dev>
References: <296105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296105#issuecomment-2000403445
X-GitHub-Login: code-asher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I have been trying to figure this out and I have no idea what is going wrong.  It seems to be trying to hit the Yarn registry but cannot because of `--offline` or something, but I do not understand why it is trying to do this when we already downloaded the dependencies.
