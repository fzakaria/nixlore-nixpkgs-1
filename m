From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.openai-triton: unbreak cuda
Date: Thu, 11 Jul 2024 18:50:52 +0000
Message-ID: <326228.c2223664408@nixpkgs.nixlore.dev>
In-Reply-To: <326228@nixpkgs.nixlore.dev>
References: <326228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326228#issuecomment-2223664408
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does this fix https://github.com/NixOS/nixpkgs/issues/325146 by any chance?

> At first glance looks like https://github.com/pybind/pybind11/issues/5224.

Yeah seems like the one, if "ignore the upstream error" count as a "fix"
