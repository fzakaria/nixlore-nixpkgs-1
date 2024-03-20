From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama when specifying acceleration as rocm
Date: Wed, 20 Mar 2024 12:19:00 +0000
Message-ID: <297081.c2009436883@nixpkgs.nixlore.dev>
In-Reply-To: <297081@nixpkgs.nixlore.dev>
References: <297081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297081#issuecomment-2009436883
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are correct @abysssol, and your comment made me figure out what's wrong. I opened a PR #297447 to add the missing libraries from the path
