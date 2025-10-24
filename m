From: "parrot7483" <parrot7483@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: systemd hardening in NixOS
Date: Fri, 24 Oct 2025 12:45:58 +0000
Message-ID: <377827.c3442972428@nixpkgs.nixlore.dev>
In-Reply-To: <377827@nixpkgs.nixlore.dev>
References: <377827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377827#issuecomment-3442972428
X-GitHub-Login: parrot7483
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been using [this](https://github.com/wallago/nix-system-services-hardened) hardening configs on my laptop for a couple weeks now and did not have a single issue.

The other day I hardend auto-epp, mullvad and udisks2 on another machine but its not working yet. 
```
UNIT                                  EXPOSURE PREDICATE HAPPY
NetworkManager-dispatcher.service          3.5 OK        🙂
NetworkManager.service                     4.2 OK        🙂
auto-epp.service                           8.0 EXPOSED   🙁
bolt.service                               5.3 MEDIUM    😐
dbus.service                               4.2 OK        🙂
docker.service                             4.8 OK        🙂
getty@tty1.service                         4.7 OK        🙂
greetd.service                             9.8 UNSAFE    😨
mullvad-daemon.service                     9.6 UNSAFE    😨
nix-daemon.service                         9.6 UNSAFE    😨
nscd.service                               4.9 OK        🙂
pcscd.service                              3.9 OK        🙂
polkit.service                             1.2 OK        🙂
reload-systemd-vconsole-setup.service      4.9 OK        🙂
rescue.service                             4.5 OK        🙂
rtkit-daemon.service                       3.1 OK        🙂
systemd-ask-password-console.service       4.3 OK        🙂
systemd-ask-password-wall.service          4.1 OK        🙂
systemd-hostnamed.service                  1.7 OK        🙂
systemd-journald.service                   4.5 OK        🙂
systemd-logind.service                     2.8 OK        🙂
systemd-oomd.service                       1.8 OK        🙂
systemd-resolved.service                   2.2 OK        🙂
systemd-rfkill.service                     4.0 OK        🙂
systemd-timesyncd.service                  2.1 OK        🙂
systemd-udevd.service                      4.9 OK        🙂
udisks2.service                            9.6 UNSAFE    😨
user@1000.service                          4.8 OK        🙂
wpa_supplicant.service                     2.7 OK        🙂
```
