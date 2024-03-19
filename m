From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Composable phases
Date: Tue, 19 Mar 2024 09:06:42 +0000
Message-ID: <296544.c2006413684@nixpkgs.nixlore.dev>
In-Reply-To: <296544@nixpkgs.nixlore.dev>
References: <296544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296544#issuecomment-2006413684
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do we need a different primitive, or do we just need to remove the runHook?

All of the other phases (including those potentially implemented out of tree) presumably use the same pattern
