From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaults: 0.9.0 -> 0.10.0
Date: Thu, 01 May 2025 13:03:40 +0000
Message-ID: <403163.c2844811577@nixpkgs.nixlore.dev>
In-Reply-To: <403163@nixpkgs.nixlore.dev>
References: <403163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403163#issuecomment-2844811577
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right. I fucked up. I tested the binary before opening the PR and had it crash when opening a gocryptfs vault. After testing with the version in  nixos-unstable, the same happened. 

I carelessly attributed the issue to something on my end instead of testing an even older version, with the unconscious assumption that the version in unstable must have worked for others.

I shouldn't have opened the PR before finding the root cause or at the very least open it as a draft and describing the issues I found during testing. 

Sorry, I'll be more careful in the future.    

I think it makes sense to close the PR, as any work that has to be done to fix it up most likely involves somebody more knowledgeable doing work that's more convenient for them to do in their own PR and my contribution here is trivial.

Thanks for testing and sorry again.
