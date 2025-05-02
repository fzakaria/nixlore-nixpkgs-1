From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: interface should be up prior to service finish
Date: Fri, 02 May 2025 04:39:10 +0000
Message-ID: <396399.c2846297029@nixpkgs.nixlore.dev>
In-Reply-To: <396399@nixpkgs.nixlore.dev>
References: <396399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396399#issuecomment-2846297029
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I removed `ActivationPolicy = "manual"` as it is redundant per `systemd.network(5)` when the link is `Unmanaged`.

```
Unmanaged=
           Takes a boolean. When "yes", no attempts are made to bring up or configure matching links, equivalent to when
           there are no matching network files. Defaults to "no".
```
