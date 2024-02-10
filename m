From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: make user configurable
Date: Sat, 10 Feb 2024 23:20:42 +0000
Message-ID: <287873.c1937349810@nixpkgs.nixlore.dev>
In-Reply-To: <287873@nixpkgs.nixlore.dev>
References: <287873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287873#issuecomment-1937349810
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] and if it is a dynamic systemd user (may not be wanted if you want secret management for privkeys / ssl certs) configurable

Sounds like an XY problem. For secret management, LoadCredential= should work?
