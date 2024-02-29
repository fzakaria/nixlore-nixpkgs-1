From: "pallix" <pallix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkmanager.ensureProfiles.profiles.<name>.ipv4.ignore-auto-dns option does not work
Date: Thu, 29 Feb 2024 09:21:41 +0000
Message-ID: <291868.c1970729003@nixpkgs.nixlore.dev>
In-Reply-To: <291868@nixpkgs.nixlore.dev>
References: <291868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291868#issuecomment-1970729003
X-GitHub-Login: pallix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here the config from my colleague:

```
[connection]
id=my-cool-wifi
uuid=$SOMEUID
type=wifi
interface-name=$INTERFACE

[wifi]
mode=infrastructure
ssid=$SSID

[wifi-security]
auth-alg=open
key-mgmt=wpa-psk
psk=$THE_SECRET_PASSWORD

[ipv4]
method=auto
ignore-auto-dns=true
dns=$DNS_IP

[ipv6]
addr-gen-mode=default
method=auto

[proxy]
```
