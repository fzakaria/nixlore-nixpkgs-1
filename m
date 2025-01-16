From: "lriesebos" <lriesebos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: forticlient
Date: Thu, 16 Jan 2025 22:58:41 +0000
Message-ID: <267158.c2597075455@nixpkgs.nixlore.dev>
In-Reply-To: <267158@nixpkgs.nixlore.dev>
References: <267158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267158#issuecomment-2597075455
X-GitHub-Login: lriesebos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#302409 was recently merged. I use it on Fedora with `openfortivpn` also from nixpkgs.
if any advice is needed on configuration of `openfortivpn-webview` with `openfortivpn`, let me know. I don't think forticlient will be packaged because it is proprietary software. so I will close this issue with that in mind, but happy to post some more info on `openfortivpn-webview`.

extra info: SSL VPN is supported by `openfortivpn` but not IPSec. based on what I understand, IPSec on Linux is a dead end, so would not expect `openfortivpn` to support that in the future.
