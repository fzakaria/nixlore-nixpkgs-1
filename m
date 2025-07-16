From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: issues connecting to VPN regardless of protocal.
Date: Wed, 16 Jul 2025 06:22:49 +0000
Message-ID: <425431.c3077049338@nixpkgs.nixlore.dev>
In-Reply-To: <425431@nixpkgs.nixlore.dev>
References: <425431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425431#issuecomment-3077049338
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The logs output is fairly interesting. Can you share your application settings? For example, the configuration that I'm using is:

```
Features:
  NetShield: Off
  Kill switch: On
    [x] Standard
    [ ] Advanced
  Port forwarding: Off

Connection:
  Protocol: WireGuard
  VPN Accelerator: On
  Moderate NAT: Off
  IPv6: On
  Custom DNS servers: Off

General:
  Auto connect: Off
  Start app minimized: Off
  Pinned tray connections: None  # Left the field empty
  Share anonymous crash reports: On
```

Also, can you share your nix configuration (and the application connection settings / configuration)?
