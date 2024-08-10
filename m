From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: revert commit breaking authentication when brcmfmac is used
Date: Sat, 10 Aug 2024 23:07:44 +0000
Message-ID: <333091.c2282307892@nixpkgs.nixlore.dev>
In-Reply-To: <333091@nixpkgs.nixlore.dev>
References: <333091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333091#issuecomment-2282307892
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here on `Broadcom BCM43a0 802.11 Hybrid Wireless Controller 6.30.223.271 (r587334)`. Still a problem.

```
dbus: fill_dict_with_properties dbus_interface=fi.w1.wpa_supplicant1.Interface.P2PDevice dbus_property=P2PDeviceConfig getter failed
wlp6s0: CTRL-EVENT-SCAN-FAILED ret=-22
... (last message repeats forever)
```
