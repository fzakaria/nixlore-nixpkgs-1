From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Thu, 27 Mar 2025 18:57:13 +0000
Message-ID: <344875.c2759117785@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2759117785
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapping in FHS and replacing the dcvclient's own wrapper I've got it to start the viewer. Unfortunately it's now failing with `Certificate is not valid: unable to get local issuer certificate` so I'll need to work out where that certificate is supposed to come from or whether it's a TLS library issue.
