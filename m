From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] home-assistant: 2023.11.0 -> 2023.11.1
Date: Sat, 04 Nov 2023 20:32:24 +0000
Message-ID: <265508.c1793547600@nixpkgs.nixlore.dev>
In-Reply-To: <265508@nixpkgs.nixlore.dev>
References: <265508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265508#issuecomment-1793547600
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `workday` tests fails because of issues with our `holidays` package. I think we are missing some bespoke build steps.

Using the PyPi sdist or wheel works, but we're pulling from Git currently.
