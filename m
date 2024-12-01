From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: 1.3 is EOL
Date: Sun, 01 Dec 2024 03:40:10 +0000
Message-ID: <357739.c2509552656@nixpkgs.nixlore.dev>
In-Reply-To: <357739@nixpkgs.nixlore.dev>
References: <357739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357739#issuecomment-2509552656
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

24.05 may be deprecated but is still receiving security fixes. Therefore I consider it important to correctly reflect the state of upstream, especially for security sensitive projects such as kanidm.

One alternative to what I’ve proposed here is to force upgrade 24.05 to kanidm 1.4, which has breaking changes.

Not sure what the module has to do with version support in the package. How would you expect it to assist?
