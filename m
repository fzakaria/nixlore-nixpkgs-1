From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.uv: patch find_uv_bin()
Date: Wed, 05 Mar 2025 07:44:27 +0000
Message-ID: <387153.c2700115453@nixpkgs.nixlore.dev>
In-Reply-To: <387153@nixpkgs.nixlore.dev>
References: <387153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387153#issuecomment-2700115453
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for handling this :)
Quick question: why not simply using `substituteInPlace` to, for instance, return the path early in the function body?
