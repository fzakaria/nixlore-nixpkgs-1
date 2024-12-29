From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdome2: fix build with GCC14
Date: Sun, 29 Dec 2024 14:41:30 +0000
Message-ID: <369133.c2564745574@nixpkgs.nixlore.dev>
In-Reply-To: <369133@nixpkgs.nixlore.dev>
References: <369133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369133#issuecomment-2564745574
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XML library (so processes untrusted input) whose last release was [in 2003](http://gdome2.cs.unibo.it/#downloads)(!), only in‐tree user is Workrave which [actually dropped support for it years ago](https://github.com/rcaelers/workrave/commit/c9860720eb99ffb4a303d8b47354d96f3b4695cb). Let’s drop this instead, as it seems useless and is probably a security risk?
