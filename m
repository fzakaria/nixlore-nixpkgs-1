From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] AMD GPUs and NixOS - 'Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)'.
Date: Sat, 07 Dec 2024 21:44:12 +0000
Message-ID: <343806.c2525319615@nixpkgs.nixlore.dev>
In-Reply-To: <343806@nixpkgs.nixlore.dev>
References: <343806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343806#issuecomment-2525319615
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the lesson to be learned here is that mixing unstable packages that - in this case, rely on Mesa - with stable systems, cause this particular manifestation.

As 24.11 has resolved this issue, for me included, are people alright if I go ahead and close this issue as resolved?
