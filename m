From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell /tmp/ directories deleted while still in use
Date: Thu, 02 May 2024 17:36:20 +0000
Message-ID: <299272.c2091139054@nixpkgs.nixlore.dev>
In-Reply-To: <299272@nixpkgs.nixlore.dev>
References: <299272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299272#issuecomment-2091139054
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't the temp directory be kept as long as it's actively in use by a shell?
