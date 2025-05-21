From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kanidm: Inconsistent declaration of admin socket path
Date: Wed, 21 May 2025 06:59:30 +0000
Message-ID: <408875.c2896821008@nixpkgs.nixlore.dev>
In-Reply-To: <408875@nixpkgs.nixlore.dev>
References: <408875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408875#issuecomment-2896821008
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The socket path issue was fixed in #408643, so I’ll close this.

> I also don't really understand the `BindPaths = [ "/run/kanidmd:/run/kanidmd" ]`. The directory should exist anyways since it's the `RuntimeDirectory`, and it should be bound automatically

True, I’m removing it in #409310.
