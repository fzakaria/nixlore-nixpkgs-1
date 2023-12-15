From: "CarlosCraveiro" <CarlosCraveiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simulide: init at 0.4.15-SR10
Date: Fri, 15 Dec 2023 19:54:25 +0000
Message-ID: <273641.c1858414864@nixpkgs.nixlore.dev>
In-Reply-To: <273641@nixpkgs.nixlore.dev>
References: <273641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273641#issuecomment-1858414864
X-GitHub-Login: CarlosCraveiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt, as per @WolfangAukang's latest recommendation, would it be ok with you if we only package version 0.14.15-SR10 for now? Additionally, I configured the platforms to only support ```x86_64-linux```. I think in the next PR we can see how to support the other meta-platforms as well, but if it's not good for you, we could see how to make the custom build to support them.
