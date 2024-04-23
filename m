From: "mmarx" <mmarx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vesktop: no audio sources in "screenshare"
Date: Tue, 23 Apr 2024 22:11:26 +0000
Message-ID: <306374.c2073558933@nixpkgs.nixlore.dev>
In-Reply-To: <306374@nixpkgs.nixlore.dev>
References: <306374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306374#issuecomment-2073558933
X-GitHub-Login: mmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: I guess these will need special attention (patching):
> 
> ```
> ❯ asar e /nix/store/0sgxryxnz9gvpv5dx0pvxps2vhs94kbc-vesktop-1.5.1/opt/Vesktop/resources/app.asar /tmp/vesktop-unpacked
> 
> ❯ find /tmp/vesktop-unpacked -name "*.node"
> ./static/dist/venmic-arm64.node
> ./static/dist/venmic-x64.node
> ./node_modules/@vencord/venmic/prebuilds/venmic-addon-linux-x64/node-napi-v7.node
> ./node_modules/@vencord/venmic/prebuilds/venmic-addon-linux-arm64/node-napi-v7.node
> ```

I'll take a look.
