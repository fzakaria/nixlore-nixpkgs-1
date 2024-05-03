From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Fri, 03 May 2024 21:58:09 +0000
Message-ID: <307731.c2093815006@nixpkgs.nixlore.dev>
In-Reply-To: <307731@nixpkgs.nixlore.dev>
References: <307731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307731#issuecomment-2093815006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a friends machine, loginctl broke which made the nixos-rebuild switch already fail

```
dbus-daemon[2845527]: [system] Activating via systemd: service name='org.freedesktop.login1' unit='dbus-org.freedesktop.login1.service' requested by ':1.22' (uid=0 pid=2847559 comm="reboot" label="kernel")
dbus-daemon[2845527]: [system] Failed to activate service 'org.freedesktop.login1': timed out (service_start_timeout=25000ms)
```
