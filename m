From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] grpc: add coments about updating related python packages for compatibility
Date: Fri, 25 Oct 2024 10:39:51 +0000
Message-ID: <349050.c2437456873@nixpkgs.nixlore.dev>
In-Reply-To: <349050@nixpkgs.nixlore.dev>
References: <349050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349050#issuecomment-2437456873
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you consider perhaps having more of a "functional" test 

I agree that functional tests should be the desired solution, however, I am not familiar at all with the python grpc stuff and adding the tests out of the initial scope of this PR, which was just adding the comments. I crated a separate issue that can help in tracking the progress of compatibility tests: https://github.com/NixOS/nixpkgs/issues/351132
