From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama when specifying acceleration as rocm
Date: Thu, 25 Apr 2024 13:59:35 +0000
Message-ID: <306654.c2077267475@nixpkgs.nixlore.dev>
In-Reply-To: <306654@nixpkgs.nixlore.dev>
References: <306654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306654#issuecomment-2077267475
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue is #305641, fixed by #306375. I ran ollama's tests on `master`, and they all passed. It'll just take some time to make it into unstable.
