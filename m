From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plymouth 24.004.60 segmentation fault
Date: Mon, 05 Aug 2024 15:48:52 +0000
Message-ID: <309259.c2269389425@nixpkgs.nixlore.dev>
In-Reply-To: <309259@nixpkgs.nixlore.dev>
References: <309259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309259#issuecomment-2269389425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This usually happens when the password prompt times out and the kernel crashes because it has no kernel. Do you have such timeout configured?
