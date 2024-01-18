From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI for commit title guidelines adherence
Date: Thu, 18 Jan 2024 12:05:29 +0000
Message-ID: <281573.c1898354154@nixpkgs.nixlore.dev>
In-Reply-To: <281573@nixpkgs.nixlore.dev>
References: <281573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281573#issuecomment-1898354154
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I appreciate the effort and would like to see this, I think it should not be too strict or pedantic. There is a balance to hit there. For example, I personally wouldn't care that much about casing. Also, there still are many cases where free-form commit titles are a thing, and people shouldn't have to contort themselves around the CI for these.

I think the best way would be to start with a small set of rules but which don't make CI red, and then expand as new edge cases are found until it handles most PRs sufficiently well.
