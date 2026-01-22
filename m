From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Thu, 22 Jan 2026 08:00:08 +0000
Message-ID: <375551.c3783049884@nixpkgs.nixlore.dev>
In-Reply-To: <375551@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551#issuecomment-3783049884
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It also packages [systemd-network-generator-hcloud](https://github.com/stephank/systemd-network-generator-hcloud), which is a tool I wrote to configure the network based on metadata provided to the server.

Do you think it fits the criteria outlined by the questions in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package? Because at least at first glance, that's not obvious to me. There are multiple tools in nixpkgs to handle "ec2-style metadata". Why can't we use e.g. cloud-init or a similar tool here? What's the argument for a bespoke solution here?
