From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Sat, 18 Jan 2025 05:57:34 +0000
Message-ID: <332296.c2599568539@nixpkgs.nixlore.dev>
In-Reply-To: <332296@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#issuecomment-2599568539
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to use this with `Home Assistant Connect ZBT-1 (previously known as Home Assistant SkyConnect)`, and seeing this:

```
Jan 18 05:52:03 justin-bieber-creek systemd[1]: Started OpenThread Border Router Agent.
Jan 18 05:52:03 justin-bieber-creek otbr-agent[253962]: [NOTE]-AGENT---: Backbone interface: enp1s0
Jan 18 05:52:05 justin-bieber-creek otbr-agent[253962]: otbr-agent[253962]: 50d.03:40:18.395 [W] P-SpinelDrive-: Wait for response timeout
Jan 18 05:52:05 justin-bieber-creek otbr-agent[253962]: 50d.03:40:18.395 [W] P-SpinelDrive-: Wait for response timeout
Jan 18 05:52:07 justin-bieber-creek otbr-agent[253962]: otbr-agent[253962]: 50d.03:40:20.397 [W] P-SpinelDrive-: Wait for response timeout
Jan 18 05:52:07 justin-bieber-creek otbr-agent[253962]: 50d.03:40:20.397 [W] P-SpinelDrive-: Wait for response timeout
Jan 18 05:52:09 justin-bieber-creek otbr-agent[253962]: otbr-agent[253962]: 50d.03:40:22.399 [W] P-SpinelDrive-: Wait for response timeout
Jan 18 05:52:09 justin-bieber-creek otbr-agent[253962]: otbr-agent[253962]: 50d.03:40:22.399 [C] Platform------: Init() at spinel_driver.cpp:82: Failure
Jan 18 05:52:09 justin-bieber-creek otbr-agent[253962]: 50d.03:40:22.399 [W] P-SpinelDrive-: Wait for response timeout
Jan 18 05:52:09 justin-bieber-creek otbr-agent[253962]: 50d.03:40:22.399 [C] Platform------: Init() at spinel_driver.cpp:82: Failure
Jan 18 05:52:11 justin-bieber-creek otbr-agent[253962]: otbr-agent[253962]: 50d.03:40:24.402 [W] P-SpinelDrive-: Wait for response timeout
Jan 18 05:52:11 justin-bieber-creek otbr-agent[253962]: 50d.03:40:24.402 [W] P-SpinelDrive-: Wait for response timeout
Jan 18 05:52:11 justin-bieber-creek systemd[1]: otbr-agent.service: Main process exited, code=exited, status=1/FAILURE
```

I suspect that it could be because I haven't flashed the thread firmware to the device yet, but I'm struggling to find any information about how to do that manually (all the documentation that I've seen says that the home-assistant add-on should take care of this automatically).
