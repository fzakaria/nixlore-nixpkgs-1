From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/labels: add bottleneck for throttling
Date: Tue, 17 Jun 2025 12:27:01 +0000
Message-ID: <417512.c2980179629@nixpkgs.nixlore.dev>
In-Reply-To: <417512@nixpkgs.nixlore.dev>
References: <417512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417512#issuecomment-2980179629
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the main reason we're using it is, because I sure don't want to deal with downloading and extracting a zip-file

I agree this is best avoided. I'm surprised there isn't a decent API built into node, but there are a lot of libraries on the npm as always. [adm-zip](https://www.npmjs.com/package/adm-zip) looks like a simple option with no transitive dependencies. So options available if we _do_ need to go down that route.
