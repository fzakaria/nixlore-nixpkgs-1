From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: big opengl cleanups
Date: Fri, 21 Jun 2024 16:48:47 +0000
Message-ID: <320228.c2183097843@nixpkgs.nixlore.dev>
In-Reply-To: <320228@nixpkgs.nixlore.dev>
References: <320228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320228#issuecomment-2183097843
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an API break. We don't do those on stable releases. nixos-hardware should just use the old options for now, and remove the removed ones.
