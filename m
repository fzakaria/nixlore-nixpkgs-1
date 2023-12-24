From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: 0.14.13 -> 0.14.14
Date: Sun, 24 Dec 2023 11:03:46 +0000
Message-ID: <276423.c1868490142@nixpkgs.nixlore.dev>
In-Reply-To: <276423@nixpkgs.nixlore.dev>
References: <276423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276423#issuecomment-1868490142
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only tested those cleanups with the flake against v0.15.0 develop branch which has lots of other changes to the GNU Autotools dependency detection, so I think it is best if we just leave this the way it is for now and make those changes along with the builds it was tested against.
