From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lime3ds: fix build
Date: Sun, 27 Oct 2024 13:47:11 +0000
Message-ID: <348927.c2440030812@nixpkgs.nixlore.dev>
In-Reply-To: <348927@nixpkgs.nixlore.dev>
References: <348927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348927#issuecomment-2440030812
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, please check ofborg failure below

This is due to an [upstream bug](https://github.com/Lime3DS/Lime3DS/commit/48447fc8c5ec6e87260665e97d65fd91306891fb) with a newer version of QT. I'll patch it with the PR until the new version is released.
