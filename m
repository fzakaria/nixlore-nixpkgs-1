From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geoserver: errors during startup
Date: Fri, 17 Nov 2023 20:12:15 +0000
Message-ID: <268157.c1817039507@nixpkgs.nixlore.dev>
In-Reply-To: <268157@nixpkgs.nixlore.dev>
References: <268157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268157#issuecomment-1817039507
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that startup script must be executed with `GEOSERVER_DATA_DIR` variable pointing to existing directory. For example `GEOSERVER_DATA_DIR=/tmp/geodata geoserver-startup`.
