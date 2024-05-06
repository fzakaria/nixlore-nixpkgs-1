From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: token can't be changed after cluster init
Date: Mon, 06 May 2024 06:34:21 +0000
Message-ID: <308201.c2095284343@nixpkgs.nixlore.dev>
In-Reply-To: <308201@nixpkgs.nixlore.dev>
References: <308201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308201#issuecomment-2095284343
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Failing to clean-up processes and systemd units

Probably fixed by https://github.com/NixOS/nixpkgs/pull/309099#issuecomment-2094962038 if implemented properly.
