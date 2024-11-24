From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Sun, 24 Nov 2024 11:58:48 +0000
Message-ID: <353651.c2495963956@nixpkgs.nixlore.dev>
In-Reply-To: <353651@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#issuecomment-2495963956
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware of this but I thought it may be a good idea to disable `DynamicUser` when the feature no longer serves any purpose. Since a static user is the only requirement for disabling `DynamicUser` and it is also the only thing preventing the database dir from being changed it would be beneficial to automatically disable it. 

I don't really have a strong opinion on this so do whatever you like the most.
