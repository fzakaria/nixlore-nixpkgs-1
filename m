From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: 1.11.1 -> 1.12.0
Date: Fri, 02 Aug 2024 16:45:54 +0000
Message-ID: <330788.c2265779196@nixpkgs.nixlore.dev>
In-Reply-To: <330788@nixpkgs.nixlore.dev>
References: <330788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330788#issuecomment-2265779196
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.12.1 is out.

This is an important update as bitwarden has changed the encryption to per key.  Prior versions of rbw will not work. 

This will need to be backported to 24.05
