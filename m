From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bustle: 0.9.2 -> 0.10.0
Date: Wed, 06 Nov 2024 14:52:06 +0000
Message-ID: <353974.r2418500272@nixpkgs.nixlore.dev>
In-Reply-To: <353974@nixpkgs.nixlore.dev>
References: <353974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353974#pullrequestreview-2418500272
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Commit log](https://gitlab.gnome.org/World/bustle/-/compare/0.9.2...0.10.0) looks okay:

- It [uses dbus-monitor](https://gitlab.gnome.org/World/bustle/-/commit/960cec3a951a1d2305a9519fe05d0ac4ce0d285c) in more cases. It might make sense to patch the path but most people will probably have it on PATH out of the box.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
