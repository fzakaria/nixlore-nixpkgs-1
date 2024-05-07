From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmbim: remove unused systemd dependency
Date: Tue, 07 May 2024 15:44:41 +0000
Message-ID: <309840.r2043566811@nixpkgs.nixlore.dev>
In-Reply-To: <309840@nixpkgs.nixlore.dev>
References: <309840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309840#pullrequestreview-2043566811
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Even then](https://gitlab.freedesktop.org/mobile-broadband/libmbim/-/blob/1.16.2/configure.ac#L126), it just depended on libgudev, so libudev should not have been needed.

Nowadays, libudev can be used for obtaining the install path you mention [through pkg-config variable](https://gitlab.freedesktop.org/mobile-broadband/libmbim/-/blob/3c3b99e503f1f9a8317f218b5da542d733d789b4/meson.build#L162) but we already set the path explicitly.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
