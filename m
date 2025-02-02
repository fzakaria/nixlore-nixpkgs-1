From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: declarative blueprints
Date: Sun, 02 Feb 2025 20:52:15 +0000
Message-ID: <377688.c2629550512@nixpkgs.nixlore.dev>
In-Reply-To: <377688@nixpkgs.nixlore.dev>
References: <377688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377688#issuecomment-2629550512
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/var/lib/foobar/blueprints/template
/var/lib/foobar/blueprints/template/inverted_binary_sensor.yaml
/var/lib/foobar/blueprints/automation
/var/lib/foobar/blueprints/automation/motion_light.yaml
/var/lib/foobar/blueprints/script
/var/lib/foobar/blueprints/script/homeassistant
/var/lib/foobar/blueprints/script/homeassistant/confirmable_notification.yaml
```

How does `confirmable_notification.yaml` end up here? Is it a default?
