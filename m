From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb3: init at 0-unstable-2025-02-17
Date: Wed, 26 Feb 2025 09:37:08 +0000
Message-ID: <383186.c2684425561@nixpkgs.nixlore.dev>
In-Reply-To: <383186@nixpkgs.nixlore.dev>
References: <383186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383186#issuecomment-2684425561
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to build
> 
> Didn't have time to figure out running the server though.

Pretty simple, just `influxdb3 serve --object-store file --data-dir ~/.influxdb3 --node-id my_node_name`, no additional config file needed.

> I assume a NixOS module will be underway soon ^^

Possibly, but I might wait for a real stable release to not broadly encourage running this beta version
