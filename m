From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Fri, 07 Feb 2025 16:33:58 +0000
Message-ID: <366190.c2643422205@nixpkgs.nixlore.dev>
In-Reply-To: <366190@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#issuecomment-2643422205
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yuyuyureka oh, that's not good. Could you please send a report to the bird Mailing list? https://bird.network.cz/?m_list That way we hopefully get this resolved soon.

But i would like to stay with bird3 as the default as it seems like a more sensible default going forward and due to our use of `mkRemovedOptionModule` it won't suprise anyone. And changing the default later would be much less of a user informed decision about which version they want to run.
