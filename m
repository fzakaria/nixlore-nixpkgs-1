From: "paperdigits" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: missing map view
Date: Mon, 28 Apr 2025 16:48:46 +0000
Message-ID: <402543.c2835872233@nixpkgs.nixlore.dev>
In-Reply-To: <402543@nixpkgs.nixlore.dev>
References: <402543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402543#issuecomment-2835872233
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> osm-gps-map has its own libsoup, it should ideally not break if a dep is missing it... Will look into this later

This is true, and osm-gps-maps does have libsoup, but darktable still seems to need it for the map module.
