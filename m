From: "MXfive" <MXfive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: 0-unstable-2025-06-24 -> 0-unstable-2025-07-10, fix update script
Date: Wed, 02 Jul 2025 06:16:52 +0000
Message-ID: <421460.c3026592266@nixpkgs.nixlore.dev>
In-Reply-To: <421460@nixpkgs.nixlore.dev>
References: <421460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421460#issuecomment-3026592266
X-GitHub-Login: MXfive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now am really lost on what to do here:
```
error: builder for '/nix/store/c0m5php5s5p5hyd1c4cphxwvpnc5asnp-vm-test-run-all-terminfo.drv' failed with exit code 1;
       last 25 log lines:
       > machine # [   10.626456] FDC 0 is a S82078B
       > machine # [   10.450620] systemd[1]: Finished Kernel Auditing.
       > machine # connecting to host...
       > machine # [   10.501159] systemd[1]: Started Name Service Cache Daemon (nsncd).
       > machine # [   10.506319] systemd[1]: Reached target Host and Network Name Lookups.
       > machine # [   10.511801] systemd[1]: Reached target User and Group Name Lookups.
       > machine # [   10.518835] systemd[1]: Starting User Login Management...
       > machine # [   10.523992] nsncd[637]: Jul 02 04:32:02.694 INFO started, config: Config { ignored_request_types: {}, worker_count: 8, handoff_timeout: 10s }, path: "/var/run/nscd/socket"
       > machine: Guest shell says: b'Spawning backdoor root shell...\n'
       > machine: connected to guest root shell
       > machine: (connecting took 11.39 seconds)
       > machine: (finished: waiting for the VM to finish booting, in 12.12 seconds)
       > machine # [   10.550776] dbus-daemon[641]: dbus[641]: Unknown username "systemd-timesync" in message bus configuration file
       > machine # [   10.665124] systemd[1]: Started D-Bus System Message Bus.
       > machine # alacritty-graphics
       > !!! Traceback (most recent call last):
       > !!!   File "<string>", line 1, in <module>
       > !!!     machine.fail("grep . /etc/terminfo-missing >&2")
       > !!! 
       > !!! RequestedAssertionFailed: command `grep . /etc/terminfo-missing >&2` unexpectedly succeeded
```
