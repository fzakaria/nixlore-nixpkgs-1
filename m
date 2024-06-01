From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: fix versioning for 1.8
Date: Sat, 01 Jun 2024 07:13:55 +0000
Message-ID: <316247.c2143336608@nixpkgs.nixlore.dev>
In-Reply-To: <316247@nixpkgs.nixlore.dev>
References: <316247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316247#issuecomment-2143336608
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to mention maintainers in the issue body, sorry:

@rushmorem @pradeepchhetri @techknowlogick @Cottand @siraben

TL;DR if you get this via mail – `nomad_1_7` was accidentally replaced with Nomad 1.8.0; it probably should be fixed as soon as possible, so somebody doesn't accidentally upgrade their cluster by assuming `nomad_1_7` would never advance a minor.
