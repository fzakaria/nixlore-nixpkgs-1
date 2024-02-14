From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: replace `rec {}` with `finalAttrs` & make overriding possible
Date: Wed, 14 Feb 2024 03:47:25 +0000
Message-ID: <288463.c1943040036@nixpkgs.nixlore.dev>
In-Reply-To: <288463@nixpkgs.nixlore.dev>
References: <288463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288463#issuecomment-1943040036
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, i see
```
(ruby.overrideAttrs({name= "fooby";})).gems.actioncable
«derivation /nix/store/qis0w9xax9b9xizigsq1x3p5jml6gdaq-fooby-actioncable-7.1.3.drv»
```

I know python has to use a local binding to avoid this issue. 

```
  localPython = python3.override {
    self = localPython;
  }
```
