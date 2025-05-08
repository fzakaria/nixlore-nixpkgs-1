From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] beets: 2.2.0 -> 2.3.0
Date: Thu, 08 May 2025 08:54:10 +0000
Message-ID: <405156.c2862277738@nixpkgs.nixlore.dev>
In-Reply-To: <405156@nixpkgs.nixlore.dev>
References: <405156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405156#issuecomment-2862277738
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failures are due to gst-python 1.26.0 failing to build:

- https://github.com/NixOS/nixpkgs/issues/405167
