From: "lriesebos" <lriesebos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: forticlient
Date: Tue, 21 Jan 2025 18:31:43 +0000
Message-ID: <267158.c2605464695@nixpkgs.nixlore.dev>
In-Reply-To: <267158@nixpkgs.nixlore.dev>
References: <267158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267158#issuecomment-2605464695
X-GitHub-Login: lriesebos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@lriesebos](https://github.com/lriesebos): As I understand it, that's just a client, not the VPN software itself. If so, this shouldn't have been closed. Despite Fortinet software being proprietary, we can still make a build recipe for it.

regarding build recipes for proprietary software, I probably judged too fast there and you are right. that could be an argument to reopen this issue. openfortivpn is not a full replacement for FortiClient VPN (i.e. no ipsec), but SSO should be fine with openfortivpn-webview.

for the question about if this is a VPN server or client, [FortiClient](https://docs.fortinet.com/product/forticlient/7.4) is the client side. afaik, the VPN server is part of their network products and cannot be downloaded separately, though I'm not a Fortinet expert.

let me know if you still think we should reopen the issue.
