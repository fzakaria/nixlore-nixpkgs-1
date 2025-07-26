From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] peering-manager: 1.8.3 -> 1.9.6
Date: Sat, 26 Jul 2025 21:51:27 +0000
Message-ID: <382862.c3123427880@nixpkgs.nixlore.dev>
In-Reply-To: <382862@nixpkgs.nixlore.dev>
References: <382862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382862#issuecomment-3123427880
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pr also fixes a issue in the current module
```
systemd[1]: Starting Poll peering sessions from routers...
peering-manager[2815135]: usage: manage.py poll_bgp_sessions [-h] [-l [LIMIT]] [-t] [--version]
peering-manager[2815135]:                                    [-v {0,1,2,3}] [--settings SETTINGS]
peering-manager[2815135]:                                    [--pythonpath PYTHONPATH] [--traceback]
peering-manager[2815135]:                                    [--no-color] [--force-color]
peering-manager[2815135]:                                    [--skip-checks]
peering-manager[2815135]: manage.py poll_bgp_sessions: error: unrecognized arguments: --all
systemd[1]: peering-manager-session-poll.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
systemd[1]: peering-manager-session-poll.service: Failed with result 'exit-code'.
systemd[1]: Failed to start Poll peering sessions from routers.
systemd[1]: peering-manager-session-poll.service: Consumed 2.966s CPU time, 90.9M memory peak.
systemd[1]: peering-manager-session-poll.service: Scheduled restart job, restart counter is at 33756.
```

Whats the current state of this pr?
