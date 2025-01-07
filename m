From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: init mergeTypes
Date: Tue, 07 Jan 2025 09:37:08 +0000
Message-ID: <364620.c2574817008@nixpkgs.nixlore.dev>
In-Reply-To: <364620@nixpkgs.nixlore.dev>
References: <364620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364620#issuecomment-2574817008
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil What do you think about this function? It abstracts the need to use attributes of a type which i think is good. Because it decouples them and allows changes without breaking.
