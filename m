From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python312Packages.triton` build failure on x86_64-linux as of `80d43970`
Date: Thu, 11 Jul 2024 18:51:50 +0000
Message-ID: <325146.c2223665939@nixpkgs.nixlore.dev>
In-Reply-To: <325146@nixpkgs.nixlore.dev>
References: <325146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325146#issuecomment-2223665939
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At first glance looks like https://github.com/pybind/pybind11/issues/5224.

An interim "solution": https://github.com/NixOS/nixpkgs/pull/326228/files#diff-12d5872269fe05b4b44d02433ddaf5804f72b72ccda1c3b488d50684ba3cf889R136-R140
