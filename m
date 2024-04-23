From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wehat-uos: link license to prevent being garbage collected
Date: Tue, 23 Apr 2024 03:07:29 +0000
Message-ID: <305929.c2071325401@nixpkgs.nixlore.dev>
In-Reply-To: <305929@nixpkgs.nixlore.dev>
References: <305929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305929#issuecomment-2071325401
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example if there is a coreutils update, it will change the hash of the output of unzipped derivation, as the derivation is still input addressed. However if the derivation has an output hash (aka fixed output derivation, FOD), it is always expected to keep the same hash despite the changes of inputs.
