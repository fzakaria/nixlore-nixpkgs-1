From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python39Full on nixos-23.11 channel (caused by Sphinx)
Date: Sun, 17 Dec 2023 01:43:38 +0000
Message-ID: <274427.c1859009078@nixpkgs.nixlore.dev>
In-Reply-To: <274427@nixpkgs.nixlore.dev>
References: <274427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274427#issuecomment-1859009078
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chekoopa I've tried cf28ee258fd5f9a52de6b9865cdb93a1f96d09b7

```
nix-build -A python39Full
/nix/store/6x7ig69vjjm1fziicgy37crgmqm01y1m-python3-3.9.18
```

I see from your build logs derivation hash is different, is it possible you have something in your overlays?

also where did you get python maintainers list? hexa's github username is @mweinelt ( it's possible that just needs to be updated )
