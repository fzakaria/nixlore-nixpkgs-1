From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: 2.2.13 -> 2.2.15
Date: Fri, 31 Jan 2025 18:14:00 +0000
Message-ID: <378330.c2628017343@nixpkgs.nixlore.dev>
In-Reply-To: <378330@nixpkgs.nixlore.dev>
References: <378330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378330#issuecomment-2628017343
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking as draft since multiplayer seems to be broken.

```rust
Binding to 0.0.0.0
Network system buffer: 208Kb
Binding to [::]
Network system buffer: 208Kb

I_Error(): SOCK_Send, error sending to node 127 (No address) #1: Operation not permitted
HMS: connecting 'https://ds.ms.srb2.org/MS/0/versions/18'...
I_ShutdownGraphics(): shut down
Shutting down joy system
I_Joystick: SDL's Joystick system has been shutdown
I_ShutdownTcpDriver: shut down
double free or corruption (out)
```

CC: @olifloof
