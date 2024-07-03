From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `thinkfan` fails to run
Date: Wed, 03 Jul 2024 09:55:21 +0000
Message-ID: <324253.c2205615106@nixpkgs.nixlore.dev>
In-Reply-To: <324253@nixpkgs.nixlore.dev>
References: <324253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324253#issuecomment-2205615106
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked, the default `/proc/acpi/ibm/thermal` directory does not exist on my system.

So do i need to reference a `hwmon` sensor? Can one of you post such a configuration, if you happen to have one?
