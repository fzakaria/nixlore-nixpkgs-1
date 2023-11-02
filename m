From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard peer fails to connect after upgrade from 23.05 ot 23.11 ( unstable )
Date: Thu, 02 Nov 2023 20:59:40 +0000
Message-ID: <264076.c1791530216@nixpkgs.nixlore.dev>
In-Reply-To: <264076@nixpkgs.nixlore.dev>
References: <264076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264076#issuecomment-1791530216
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, yeah I already have both of those options enabled without success:
> 
> ```
> persistentKeepalive = 25;
> dynamicEndpointRefreshRestartSeconds = 5;
> ```

Did you also try dynamicEndpointRefreshSeconds (without the "Restart" part)? (I don't think there will be any loop/retry without that one.)
