From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python313Packages.paho-mqtt_1: drop"
Date: Tue, 22 Apr 2025 10:25:31 +0000
Message-ID: <400792.c2820877232@nixpkgs.nixlore.dev>
In-Reply-To: <400792@nixpkgs.nixlore.dev>
References: <400792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400792#issuecomment-2820877232
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `packageOverrides`. We generally don't maintain multiple versions of a package inside `python3Packages` other than some very careful exceptions.
