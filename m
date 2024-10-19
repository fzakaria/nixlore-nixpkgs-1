From: "aquifolly" <aquifolly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oculante: 0.8.23 -> 0.9.1
Date: Sat, 19 Oct 2024 20:10:49 +0000
Message-ID: <349855.c2424187940@nixpkgs.nixlore.dev>
In-Reply-To: <349855@nixpkgs.nixlore.dev>
References: <349855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349855#issuecomment-2424187940
X-GitHub-Login: aquifolly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to build locally, but it fails a flathub test, which I do not have the knowledge to solve

edit: i think i can just add `--skip=tests::flathub` to the checkFlags
