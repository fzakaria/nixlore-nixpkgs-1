From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 2.0.6 -> 2.0.7
Date: Tue, 25 Mar 2025 17:15:43 +0000
Message-ID: <393130.r2714570783@nixpkgs.nixlore.dev>
In-Reply-To: <393130@nixpkgs.nixlore.dev>
References: <393130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393130#pullrequestreview-2714570783
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

aarch64-linux fails with:

```
       > meson.build:1:0: ERROR: Unknown options: "plugin_msr, plugin_redfish, plugin_synaptics_mst"
```
