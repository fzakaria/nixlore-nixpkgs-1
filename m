From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/klipper: preserve SAVE_CONFIG for nixos-managed config
Date: Wed, 08 Jan 2025 18:55:48 +0000
Message-ID: <370704.c2578396415@nixpkgs.nixlore.dev>
In-Reply-To: <370704@nixpkgs.nixlore.dev>
References: <370704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370704#issuecomment-2578396415
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >  But I do want to have a default config!
> 
> I'm not really sure what you mean by that, I think there might be a misunderstanding? With this PR, what I mentioned would still allow for a default config.

What I mean is that I want default config while retaining the option to edit it in arbitrary locations. E.g if I am building an image for a generic printer platform, and I want to provide a default for it, but not to restrict end user in any way.
