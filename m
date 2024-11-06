From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.21.2831 -> 0.22.893
Date: Wed, 06 Nov 2024 22:59:43 +0000
Message-ID: <353606.c2460964038@nixpkgs.nixlore.dev>
In-Reply-To: <353606@nixpkgs.nixlore.dev>
References: <353606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353606#issuecomment-2460964038
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the dotnet update applicable to the old version? If it's only necessary for the updated version and the old version doesn't work with it, please squash those two commits as that's one logical step. Any changes to the derivation done to make the update possible are typically included in the update commit.
