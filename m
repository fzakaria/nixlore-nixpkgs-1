From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teleport_18: init at 18.1.1
Date: Thu, 18 Sep 2025 08:28:15 +0000
Message-ID: <411095.c3306171823@nixpkgs.nixlore.dev>
In-Reply-To: <411095@nixpkgs.nixlore.dev>
References: <411095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411095#issuecomment-3306171823
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this workaround, but it feels a bit hacky:

```
teleport_16.override { buildTeleport = args: buildTeleport (args // { withRdpClient = false; })
```
