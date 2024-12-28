From: "anatawa12" <anatawa12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alcom: 1.8.2 -> 1.0.1
Date: Sat, 28 Dec 2024 15:05:49 +0000
Message-ID: <368786.c2564354064@nixpkgs.nixlore.dev>
In-Reply-To: <368786@nixpkgs.nixlore.dev>
References: <368786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368786#issuecomment-2564354064
X-GitHub-Login: anatawa12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  have opted to hijack git rev-parse HEAD to print nixpkgs-<GIT_TAG> instead.

Can you hijack to print actual commit hash used when download instead? the purpose of the commit hash is to determine which version actually user is using.
Version name is shared between multiple commits and if some builds between tag and tag.
If it's not possible it's OK.

----

I will add support for non-git environment build in the future version. I was intended to support such cases in application code but I forgot to support in build script.
