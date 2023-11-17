From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geoserver: errors during startup
Date: Fri, 17 Nov 2023 20:19:23 +0000
Message-ID: <268157.c1817048365@nixpkgs.nixlore.dev>
In-Reply-To: <268157@nixpkgs.nixlore.dev>
References: <268157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268157#issuecomment-1817048365
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that startup script must be executed with `GEOSERVER_DATA_DIR` variable pointing to existing directory. For example `GEOSERVER_DATA_DIR=/tmp/geodata geoserver-startup`.

Yes, `GEOSERVER_DATA_DIR` should be set before starting. Maybe some default like `/tmp/geodata` is a good one, but only if not provided by user.
