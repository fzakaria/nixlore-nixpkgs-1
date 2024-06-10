From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: 0.5.1.0 -> 9.6.2
Date: Mon, 10 Jun 2024 03:28:44 +0000
Message-ID: <317840.c2157130868@nixpkgs.nixlore.dev>
In-Reply-To: <317840@nixpkgs.nixlore.dev>
References: <317840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317840#issuecomment-2157130868
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The API changed a lot actually, and I have to change the module to reflect that. E.g. structurally update the host module definition. 
@alyaeanyx Would you open to that? Or you have better idea how this would proceed. 

I have the first iteration here: [`deffc1c` (#317840)](https://github.com/NixOS/nixpkgs/pull/317840/commits/deffc1c851bba9934d83063e060e19ceeb461a2b)
