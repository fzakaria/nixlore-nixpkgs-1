From: "gale-explores" <gale-explores@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slimevr: 0.13.2 -> 0.14.1
Date: Wed, 23 Apr 2025 15:33:00 +0000
Message-ID: <398432.c2824707476@nixpkgs.nixlore.dev>
In-Reply-To: <398432@nixpkgs.nixlore.dev>
References: <398432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398432#issuecomment-2824707476
X-GitHub-Login: gale-explores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main website links to the GitHub repository and the translation site also

How about switching `homepage` to slimevr.dev and adding in a `longDescription` based on the GitHub readme?

```md
App for SlimeVR ecosystem. It orchestrates communication between multiple sensors and integrations, like SteamVR.

Sensors implementations:

- [SlimeVR Tracker for ESP](https://github.com/SlimeVR/SlimeVR-Tracker-ESP) - ESP microcontrollers and multiple IMUs are supported
- [owoTrack Mobile App](https://github.com/abb128/owoTrackVRSyncMobile) - use phones as trackers (limited functionality and compatibility)
- [SlimeVR Wrangler](https://github.com/carl-anders/slimevr-wrangler) - use Nintendo Switch Joycon controllers as trackers

Integrations:

- Use [SlimeVR OpenVR Driver](https://github.com/SlimeVR/SlimeVR-OpenVR-Driver) as a driver for SteamVR.
- Use built-in OSC Trackers support for FBT integration with VRChat, PCVR or Standalone.
- Use built-in VMC support for sending and receiving tracking data to and from other apps such as VSeeFace.
- Export recordings as .BVH files to integrate motion capture data into 3d applications such as Blender.

More at https://docs.slimevr.dev/tools/index.html.
```
