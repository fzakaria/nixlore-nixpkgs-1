From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenTracing should be dropped
Date: Mon, 28 Oct 2024 07:28:00 +0000
Message-ID: <261927.c2440745751@nixpkgs.nixlore.dev>
In-Reply-To: <261927@nixpkgs.nixlore.dev>
References: <261927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261927#issuecomment-2440745751
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And a single remaining dependent:
>
> [ ] python3Packages.gevent, @bjornfor

It seems to be there only for passthru.tests, for build time checking of reverse deps, to prevent breaking opentracing on gevent updates. So that reference can be removed without loss.
