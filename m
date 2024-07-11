From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix pynitrokey dependencies on Python 3.12
Date: Thu, 11 Jul 2024 10:49:27 +0000
Message-ID: <325770.c2222615042@nixpkgs.nixlore.dev>
In-Reply-To: <325770@nixpkgs.nixlore.dev>
References: <325770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325770#issuecomment-2222615042
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we don't need to remove capstone 4 from the dependencies, #326281 makes capstone 4 build in python 3.12 as well.
