From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm: fix build failure on darwin
Date: Mon, 27 May 2024 22:59:30 +0000
Message-ID: <315141.c2134122968@nixpkgs.nixlore.dev>
In-Reply-To: <315141@nixpkgs.nixlore.dev>
References: <315141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315141#issuecomment-2134122968
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also confused – weren't we supposed to be able to build security tool again?

So this just applies the same workaround that was used for `x509-system`. A lot of packages, including `http-client-tls` have switched over to `crypton-x509-system`, which inherits the same issue with `security`.

I can try out the security-tool approach ~tomorrow~some time. Has anyone managed to build it?
