From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valhalla: 3.4.0 -> 3.5.1
Date: Sun, 02 Feb 2025 19:08:47 +0000
Message-ID: <375449.c2629517421@nixpkgs.nixlore.dev>
In-Reply-To: <375449@nixpkgs.nixlore.dev>
References: <375449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375449#issuecomment-2629517421
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does osmscout-server work with valhalla 3.5.1? There's no valhalla.json-3.5.1 here: https://github.com/rinigus/osmscout-server/tree/master/data, so it probably won't work (There are no unit-tests, so you'd need to run osmscout-server manually and test it with e.g. pure-maps to see if routing still works correctly). Since osmscout-server is currently the only package in nixpkgs that depends on valhalla, either we need to keep a copy of valhalla 3.4 around for osmscout-server to use, or we need to wait until osmscout-server is able to use valhalla 3.5 before updating the main valhalla package.
