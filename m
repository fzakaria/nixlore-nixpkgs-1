From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "dbus: Switch default implementation to broker"
Date: Fri, 19 Apr 2024 19:20:30 +0000
Message-ID: <305273.c2067158830@nixpkgs.nixlore.dev>
In-Reply-To: <305273@nixpkgs.nixlore.dev>
References: <305273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305273#issuecomment-2067158830
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we restrict it to a future release-24.05 branch? I'm not sure if it's worth going back and forth on dbus for unstable users, if the ultimate goal is to use dbus-broker.
