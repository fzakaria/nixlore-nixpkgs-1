From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpa_supplicant/hostapd: 2.10 -> 2.11
Date: Sat, 10 Aug 2024 23:00:23 +0000
Message-ID: <330386.c2282306305@nixpkgs.nixlore.dev>
In-Reply-To: <330386@nixpkgs.nixlore.dev>
References: <330386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330386#issuecomment-2282306305
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks wifi for `Broadcom BCM43a0 802.11 Hybrid Wireless Controller 6.30.223.271 (r587334)`

```
dbus: fill_dict_with_properties dbus_interface=fi.w1.wpa_supplicant1.Interface.P2PDevice dbus_property=P2PDeviceConfig getter failed
wlp6s0: CTRL-EVENT-SCAN-FAILED ret=-22
... (last message repeats forever)
```

please revert.
