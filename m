From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: init addTmateBreakpoint
Date: Sun, 18 Aug 2024 16:44:08 +0000
Message-ID: <334924.c2295322134@nixpkgs.nixlore.dev>
In-Reply-To: <334924@nixpkgs.nixlore.dev>
References: <334924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334924#issuecomment-2295322134
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for adding this. It is a potential footgun, but often helpful. One way to mitigate the security issue is to leverage tmate's cli a bit more:

```
tmate -a ~/.ssh/authorized_keys
```

So people can add the hook, but also place their public keys into an envvar or file and the hook uses it.
