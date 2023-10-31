From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Tue, 31 Oct 2023 18:51:52 +0000
Message-ID: <264621.c1787812836@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#issuecomment-1787812836
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ffmpeg is the only package in Nixpkgs that uses Media SDK, so I'm assuming that removing Media SDK from the top level package set would largely go unnoticed as long as ffmpeg could dispatch to it.
