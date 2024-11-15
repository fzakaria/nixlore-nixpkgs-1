From: "emhamm" <emhamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd leaks file descriptors
Date: Fri, 15 Nov 2024 12:12:35 +0000
Message-ID: <355205.c2478682495@nixpkgs.nixlore.dev>
In-Reply-To: <355205@nixpkgs.nixlore.dev>
References: <355205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355205#issuecomment-2478682495
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question, I don't know where exactly the difference is in other distros, but as https://github.com/NixOS/nixpkgs/issues/355205#issuecomment-2468533947 fixes the issue and shuffles things around regarding bpf_firewall_close() in cgroups, and fedora ships firewalld, maybe they just do not use the feature?
