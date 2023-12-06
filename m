From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeNugetSource: do not substitute and build local, fix meta.description being overwritten, misc cleanup
Date: Wed, 06 Dec 2023 22:30:31 +0000
Message-ID: <272505.r1768742779@nixpkgs.nixlore.dev>
In-Reply-To: <272505@nixpkgs.nixlore.dev>
References: <272505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272505#pullrequestreview-1768742779
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

The copying over is probably an artifact from a time where this derivation actually unpacked the sources instead of just copying over files. If we test that such a change doesn't break any existing functionality, we can probably use it to optimize space usage

Reviewed-by: mdarocha <mdarocha@users.noreply.github.com>
