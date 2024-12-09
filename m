From: "illuhad" <illuhad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Mon, 09 Dec 2024 08:02:39 +0000
Message-ID: <360893.c2527202200@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2527202200
X-GitHub-Login: illuhad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, bitcode linking looks better now! But I do find it curious that there's no `oclc_isa_*.bc` and `oclc_abi_version_*.bc` that is linked. Without them, it's unlikely that the bitcode libraries are configured correctly, although that might not be the cause for the JIT error that you are seeing.
Does it report what it is still unhappy with if you set the environment variables that it mentions?
