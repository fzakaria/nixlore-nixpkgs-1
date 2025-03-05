From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Wed, 05 Mar 2025 07:59:40 +0000
Message-ID: <375328.c2700145509@nixpkgs.nixlore.dev>
In-Reply-To: <375328@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#issuecomment-2700145509
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coderofsalvation 

I just tested the package

```
nix-build -A xrsh
/nix/store/9w46iwzjh37gawj2lmbx2rmq5z83bwlr-xrsh-0.143-unstable-2025-02-28

./result/bin/xrsh
```

App is loading in my Firefox browser, but doesn't allow me to type any character to select choice from

```
1) boot xrsh.iso Linux ❤️
f) other awesome NLnet FOSS projects ❤️
j) just give me an javascript-console in WebXR instantly
k) connect a remote keyboard
 
enter choice>
```
