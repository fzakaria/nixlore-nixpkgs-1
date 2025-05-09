From: "wgordon17" <wgordon17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: add darwin support
Date: Fri, 09 May 2025 21:43:05 +0000
Message-ID: <402861.c2867936240@nixpkgs.nixlore.dev>
In-Reply-To: <402861@nixpkgs.nixlore.dev>
References: <402861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402861#issuecomment-2867936240
X-GitHub-Login: wgordon17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successful build on darwin 🙌 

```
Finished cargoCheckHook
checkPhase completed in 8 minutes 38 seconds
Running phase: installPhase
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-kanidm-1.5.0.drv-0/ in /nix/store/xmysfcp1xrk34mmnzrv4364fqn5ysc92-kanidm-1.5.0...
patching script interpreter paths in /nix/store/xmysfcp1xrk34mmnzrv4364fqn5ysc92-kanidm-1.5.0
stripping (with command strip and flags -S) in  /nix/store/xmysfcp1xrk34mmnzrv4364fqn5ysc92-kanidm-1.5.0/lib /nix/store/xmysfcp1xrk34mmnzrv4364fqn5ysc92-kanidm-1.5.0/bin
/nix/store/xmysfcp1xrk34mmnzrv4364fqn5ysc92-kanidm-1.5.0
```

Marking this as ready for review now
