From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ddclient: generic secrets
Date: Sun, 13 Jul 2025 20:58:10 +0000
Message-ID: <423898.c3067297649@nixpkgs.nixlore.dev>
In-Reply-To: <423898@nixpkgs.nixlore.dev>
References: <423898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423898#issuecomment-3067297649
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not directly opposed to secretsFile (I think I worded myself wrong when comparing to extraConfig -- and I agree with your reasons here), but I prefer to use specific options as much as possible.

> Ultimately it's a design question, but if you don't want a generic secretFile it ultimately forces you into knowing all possible options that ddclient might take and making config options for them.

I wish I knew the history of https://ddclient.net/protocols.html. How often does the schema change?
