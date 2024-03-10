From: "cmspam" <cmspam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus : Added openvswitch integration to incus service
Date: Sun, 10 Mar 2024 20:40:44 +0000
Message-ID: <294754.c1987355738@nixpkgs.nixlore.dev>
In-Reply-To: <294754@nixpkgs.nixlore.dev>
References: <294754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294754#issuecomment-1987355738
X-GitHub-Login: cmspam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see this pull request for the test:
https://github.com/NixOS/nixpkgs/pull/294819

I can confirm that it fails at present (incus can't find openvswitch binaries), but passes without issue with openvswitch in incus's path.
