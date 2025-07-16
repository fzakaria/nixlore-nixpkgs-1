From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: issues connecting to VPN regardless of protocal.
Date: Wed, 16 Jul 2025 12:29:47 +0000
Message-ID: <425431.c3078360627@nixpkgs.nixlore.dev>
In-Reply-To: <425431@nixpkgs.nixlore.dev>
References: <425431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425431#issuecomment-3078360627
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I turned on the kill switch and left it on standard and got the same error when connecting via OpenVPN.

Wireguard traffic gets routed out, but DNS fails

```
vendion on vili ~
➜ ping 8.8.8.8
PING 8.8.8.8 (8.8.8.8) 56(84) bytes of data.
64 bytes from 8.8.8.8: icmp_seq=1 ttl=119 time=44.7 ms
64 bytes from 8.8.8.8: icmp_seq=2 ttl=119 time=61.7 ms
^C
--- 8.8.8.8 ping statistics ---
2 packets transmitted, 2 received, 0% packet loss, time 1002ms
rtt min/avg/max/mdev = 44.714/53.229/61.745/8.515 ms

vendion on vili ~ took 1s
➜ ping google.com
PING google.com (2607:f8b0:4002:c08::8a) 56 data bytes
^C
--- google.com ping statistics ---
8 packets transmitted, 0 received, 100% packet loss, time 7146ms
```

Edit: After turning off Port Forwarding DNS works when using wireguard which seems odd...
