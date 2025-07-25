From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ddclient: generic secrets
Date: Fri, 25 Jul 2025 19:11:40 +0000
Message-ID: <423898.r3056537345@nixpkgs.nixlore.dev>
In-Reply-To: <423898@nixpkgs.nixlore.dev>
References: <423898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423898#pullrequestreview-3056537345
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

We should think about how to model the config file properly with NixOS options and make it [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) compliant, but in the meantime this is a good escape hatch, which is in line with the current module options.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
