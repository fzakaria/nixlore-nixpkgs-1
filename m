From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit's cdi not completing before docker.service leading to failing containers which require nvidia gpu on boot
Date: Thu, 15 May 2025 10:04:13 +0000
Message-ID: <353059.c2883267417@nixpkgs.nixlore.dev>
In-Reply-To: <353059@nixpkgs.nixlore.dev>
References: <353059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353059#issuecomment-2883267417
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leoperegrino and the rest; long time overdue, but I have created upstream https://github.com/moby/moby/issues/49989 as well as the fix https://github.com/moby/moby/pull/49990, that I was able to reproduce it fixes the problem
