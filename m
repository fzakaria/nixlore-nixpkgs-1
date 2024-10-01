From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Tue, 01 Oct 2024 00:04:28 +0000
Message-ID: <281331.c2384524577@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#issuecomment-2384524577
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Wow, thanks for that test! At some point I tried to work out how to automate testing for this feature and kind of gave up as "tests within tests are broken". Good to see that it is possible.
I added my own stuff to the test for more edge-cases that I ran into. I think it should be good to go now. In theory JSON is better, but I think better to get this work in and do it as a follow-up if needed.
