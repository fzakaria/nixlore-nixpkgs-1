From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go-mockery is not overridable because of rec attrset
Date: Mon, 23 Oct 2023 10:25:10 +0000
Message-ID: <262237.c1774889887@nixpkgs.nixlore.dev>
In-Reply-To: <262237@nixpkgs.nixlore.dev>
References: <262237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262237#issuecomment-1774889887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you please elaborate why we shouldn't fix the issue?

Because it is not the issue, it is an issue for literally **every** package.

> There are packages with the same solution as I described. See

People shouldn't do this as it doesn't do what people expect. You must update the source hash otherwise you build the same thing under different name nad we have override/overrideAttrs for that
