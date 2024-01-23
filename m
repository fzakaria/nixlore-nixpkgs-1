From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Tue, 23 Jan 2024 22:18:39 +0000
Message-ID: <282912.c1907014805@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#issuecomment-1907014805
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie: Thanks for your kind words and this helpful hint! 

> The [release notes](https://github.com/healthchecks/healthchecks/releases/tag/v3.1) mention upgrading to django 5, but I wasn't able to figure this out -- pytest-django seems to rely on django 4 and fail. Do you think it would be good to follow upstream in this regard?

Yes, right! The (very basic) nixos integration tests seemed to pass anyway, but I had simply had missed that django_5 exists in nixpkgs (django is still 4.2.9). So just forced pushed and will ask ofborg to run the test.
