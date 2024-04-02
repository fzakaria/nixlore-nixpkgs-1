From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: Switch default implementation to broker
Date: Tue, 02 Apr 2024 23:25:16 +0000
Message-ID: <299812.r1975228430@nixpkgs.nixlore.dev>
In-Reply-To: <299812@nixpkgs.nixlore.dev>
References: <299812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299812#pullrequestreview-1975228430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To retain the other dbus-tools please add ``environment.systemPackages = [ pkgs.dbus ];`` unconditionally.
