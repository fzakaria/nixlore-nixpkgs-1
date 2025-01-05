From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6.qtwebengine: fix build on darwin, disable metal shader compilation
Date: Sun, 05 Jan 2025 17:36:04 +0000
Message-ID: <359755.c2571698729@nixpkgs.nixlore.dev>
In-Reply-To: <359755@nixpkgs.nixlore.dev>
References: <359755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359755#issuecomment-2571698729
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wrong about the `fixupPhase` hang, the phase finally finished, just slow.
