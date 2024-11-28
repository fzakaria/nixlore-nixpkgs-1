From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-url-dispatcher: Fix libexec binary location in services
Date: Thu, 28 Nov 2024 23:05:53 +0000
Message-ID: <359687.c2506839731@nixpkgs.nixlore.dev>
In-Reply-To: <359687@nixpkgs.nixlore.dev>
References: <359687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359687#issuecomment-2506839731
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
machine # [  148.110280] dbus-daemon[1315]: [session uid=1000 pid=1315] Activating via systemd: service name='com.lomiri.URLDispatcher' unit='lomiri-url-dispatcher.service' requested by ':1.47' (uid=1000 pid=1582 comm="/nix/store/vis8zcvl08n6g4f9vgvxb21i7fdkk88r-ayatan" label="kernel")
[...]
machine # [  148.687489] lomiri-url-disp[1662]: gboolean overlay_tracker_badurl(OverlayTracker*, long unsigned int, const gchar*): assertion 'tracker != nullptr' failed
machine # [  148.692080] lomiri-url-disp[1662]: Unable to open url 'calendar://' requested from pid '1582'.
```

LGTM on OfBorg's run (calendar app is not packaged yet so that error's fine, but at least it's running again now).
