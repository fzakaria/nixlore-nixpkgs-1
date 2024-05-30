From: "Hentioe" <Hentioe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termius: 8.1.2 -> 8.12.5
Date: Thu, 30 May 2024 16:38:52 +0000
Message-ID: <315946.c2140201875@nixpkgs.nixlore.dev>
In-Reply-To: <315946@nixpkgs.nixlore.dev>
References: <315946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315946#issuecomment-2140201875
X-GitHub-Login: Hentioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that if an existing host configured for Mosh connection cannot connect successfully, you need to disable Mosh and then enable it, and then you can connect normally. After all, this is a closed source software, and I can't tell whether it is related to the version upgrade.
