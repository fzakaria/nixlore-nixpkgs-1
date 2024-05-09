From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy-sarif: init at 0.4.2
Date: Thu, 09 May 2024 08:14:18 +0000
Message-ID: <266558.c2102176898@nixpkgs.nixlore.dev>
In-Reply-To: <266558@nixpkgs.nixlore.dev>
References: <266558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266558#issuecomment-2102176898
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @isabelroses could you try to run this again? i'm not really sure how this could happen unless there was maybe a corrupted download for the archive. this doesn't happen for me (on the same architecture) or uncenter, so i'm a bit curious here
> 
> Result of `nixpkgs-review pr 266558` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package built:

Yeah I figured the same, just ran it on a different system to be 100% sure. it's working now.
