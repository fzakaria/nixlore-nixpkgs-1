From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.migraphx: override oneDNN
Date: Thu, 19 Jun 2025 16:31:36 +0000
Message-ID: <416821.c2988650122@nixpkgs.nixlore.dev>
In-Reply-To: <416821@nixpkgs.nixlore.dev>
References: <416821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416821#issuecomment-2988650122
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the upside? Usually don't we remove these older versioned packages once there are no users?

This way it's clear who's responsible for making sure oneDNN version 2 still works and we won't forget to remove the package when it's not needed anymore.
I think in general, versioned attributes should be avoided as much as possible.
