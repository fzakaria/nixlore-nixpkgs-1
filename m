From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vouch-proxy: init
Date: Tue, 02 Apr 2024 03:06:01 +0000
Message-ID: <299381.c2030991986@nixpkgs.nixlore.dev>
In-Reply-To: <299381@nixpkgs.nixlore.dev>
References: <299381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299381#issuecomment-2030991986
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to close this for now.  This does work, but my usecase is protecting multiple applications with different authorization requirements, which the current module does not cover as it may require a vouch proxy per-service.  I'll revisit this when I have it working better for multiple applications.
