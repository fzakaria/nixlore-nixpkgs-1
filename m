From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: make user configurable
Date: Sun, 11 Feb 2024 21:56:55 +0000
Message-ID: <287873.c1937885113@nixpkgs.nixlore.dev>
In-Reply-To: <287873@nixpkgs.nixlore.dev>
References: <287873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287873#issuecomment-1937885113
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [...] and if it is a dynamic systemd user (may not be wanted if you want secret management for privkeys / ssl certs) configurable
> 
> Sounds like an XY problem. For secret management, LoadCredential= should work?

agenix for example requires a system wide user to give the user read permissions on the file. But I don't think that's the right place to discuss about the pro and cons about different secret management solutions.

Why don't we just let the user decide what they need and provide sensible defaults for Users who don't want to decide so that they don't have to do it.
