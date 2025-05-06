From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nushell: add system-clipboard to features
Date: Tue, 06 May 2025 12:33:23 +0000
Message-ID: <404387.c2854407792@nixpkgs.nixlore.dev>
In-Reply-To: <404387@nixpkgs.nixlore.dev>
References: <404387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404387#issuecomment-2854407792
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe this is needed. If you want `nushell` with the system clipboard feature you can use `nushell.override { additionalFeatures = [ "system-clipboard" ]; }`

And with [upsteam](https://github.com/NixOS/nixpkgs/pull/404387#issuecomment-2852961260) not including it by default, I'm not sure if this is really a thing we should be doing in nixpkgs.
