From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Systemd 257
Date: Wed, 11 Dec 2024 02:22:51 +0000
Message-ID: <356818.c2533477044@nixpkgs.nixlore.dev>
In-Reply-To: <356818@nixpkgs.nixlore.dev>
References: <356818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356818#issuecomment-2533477044
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that the release has happened, I'm going to get my machine cranking building this overnight seeing if I can boot with it.

Lennart Poettering has published [a series of Mastodon posts](https://mastodon.social/tags/systemd257) about this release's highlights ([source](https://old.reddit.com/r/systemd/comments/1hbc4s9/systemd_257_released/m1fbp5w/)):

1. [Creating fully locked accounts with sysusers.d](https://mastodon.social/@pid_eins/113395418561365864)
2. [Combined signed PCR policies and local systemd-pcrlock policies](https://mastodon.social/@pid_eins/113404057459642225)
3. [Progress report terminal escape sequences for long-running operations](https://mastodon.social/@pid_eins/113406672373007116)
4. [UKIs with multiple "profiles"](https://mastodon.social/@pid_eins/113423432232653226)
5. [sd-varlink, and more use of Varlink](https://mastodon.social/@pid_eins/113429571219875759)
6. [Extending systemd-ask-password to the user scope](https://mastodon.social/@pid_eins/113435078590868715)
7. [A Secure Attention Key sequence to bring you to a secure login prompt](https://mastodon.social/@pid_eins/113441330932924520)
8. [Propagating user SSH keys into systemd-nspawn containers](https://mastodon.social/@pid_eins/113446270534758537)
9. [Deferred reactivation of systemd timers](https://mastodon.social/@pid_eins/113468949960210477)
10. [IPE policies](https://mastodon.social/@pid_eins/113474628446972762)
11. [Credentials to control the shell prompt](https://mastodon.social/@pid_eins/113480519788031317)
12. [Logging when networking sysctls are changed outside of systemd-networkd](https://mastodon.social/@pid_eins/113491516929371648)
13. [CPU microcode add-ons for UKIs](https://mastodon.social/@pid_eins/113505888590064562)
14. [systemd-sbsign — Secure Boot signing tool](https://mastodon.social/@pid_eins/113508663882187676)
15. [logind support for hidraw devices (gamepads, fancy keyboards, etc.)](https://mastodon.social/@pid_eins/113514266248183685)
16. [userdbctl options for filtering list of users](https://mastodon.social/@pid_eins/113520730307228083)
17. [MAC-address-based enx* alternate network link names](https://mastodon.social/@pid_eins/113526181930069497)
18. [Optional file/symlink creation with tmpfiles.d](https://mastodon.social/@pid_eins/113542791707767760)
19. [RestartMode=debug to restart services in debug mode if they fail](https://mastodon.social/@pid_eins/113548780685011324)
20. [Listing service invocations with journalctl](https://mastodon.social/@pid_eins/113553862192857423)
21. [SupplementFor= for systemd-repart](https://mastodon.social/@pid_eins/113559499843745770)
22. [Multiple Devicetree blobs in a single UKI](https://mastodon.social/@pid_eins/113565367864400184)
23. [varlinkctl over SSH](https://mastodon.social/@pid_eins/113582241211076013)
24. [Installing Secure Boot databases with bootctl](https://mastodon.social/@pid_eins/113587886819830702)
25. [Automatically downloading and importing sysexts, confexts, etc. on boot](https://mastodon.social/@pid_eins/113593858094990730)
26. [Designated maintenance times for scheduled reboots](https://mastodon.social/@pid_eins/113622180396380788)
27. [PrivatePids= for PID namespacing](https://mastodon.social/@pid_eins/113628059773250732)
