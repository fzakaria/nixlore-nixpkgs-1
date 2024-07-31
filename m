From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libwacom: checks are flakey
Date: Wed, 31 Jul 2024 16:24:45 +0000
Message-ID: <328140.c2260907269@nixpkgs.nixlore.dev>
In-Reply-To: <328140@nixpkgs.nixlore.dev>
References: <328140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328140#issuecomment-2260907269
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still seems to be failing due to timeout, and I'm encountering this on 2.12.2 (which is after the abovementioned PR).

```
Running phase: checkPhase
mesonCheckPhase flags: ''
[1-10/10] 🌑 libwacom:all / test-ltversion                                 0/30s^M 1/10 libwacom:all / files-in-git                          SKIP >
 2/10 libwacom:all / test-ltversion                        OK              0.05s
[3-10/10] 🌒 libwacom:all / pytest test_udev_rules.py                      0/30s^M 3/10 libwacom:all+valgrind / test-stylus-validity         OK   >
[4-10/10] 🌓 libwacom:all / pytest test_udev_rules.py                      0/30s^M[4-10/10] 🌔 libwacom:all / pytest test_svg.py                  >
[5-10/10] 🌕 libwacom:all / pytest test_svg.py                             0/30s^M 5/10 libwacom:all+valgrind / test-load                    OK   >
[6-10/10] 🌖 libwacom:all / pytest test_svg.py                             1/30s^M[6-10/10] 🌗 libwacom:all / pytest test_libwacom.py             >
[7-10/10] 🌘 libwacom:all / pytest test_libwacom.py                        1/30s^M[7-10/10] 🌑 libwacom:all / pytest test_data_files.py           >
[8-10/10] 🌒 libwacom:all / pytest test_data_files.py                      3/30s^M[8-10/10] 🌓 libwacom:all / pytest test_udev_rules.py           >
[9-10/10] 🌘 libwacom:all / pytest test_udev_rules.py                     16/30s^M[9-10/10] 🌑 libwacom:all / pytest test_data_files.py           >
[10/10] 🌖 libwacom:all / pytest test_udev_rules.py                       21/30s^M[10/10] 🌗 libwacom:all / pytest test_udev_rules.py             >
10/10 libwacom:all / pytest test_udev_rules.py             TIMEOUT        30.19s   killed by signal 15 SIGTERM
```
