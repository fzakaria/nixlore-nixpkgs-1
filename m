From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Sat, 08 Jun 2024 20:55:00 +0000
Message-ID: <318306.c2156180126@nixpkgs.nixlore.dev>
In-Reply-To: <318306@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#issuecomment-2156180126
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deployed this to some of my infrastructure (using my old grafana flow configs). Also verified changes in the config file cause a reload (not restart), and are picked up successfully.
