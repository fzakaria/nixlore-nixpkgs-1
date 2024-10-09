From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-09-21
Date: Wed, 09 Oct 2024 00:44:40 +0000
Message-ID: <343421.c2401054693@nixpkgs.nixlore.dev>
In-Reply-To: <343421@nixpkgs.nixlore.dev>
References: <343421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343421#issuecomment-2401054693
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `amdvlk` is broken in staging-next, and may require #344568
Edit: I can confirm I managed to build staging-next's `amdvlk` after applying that patch to `glslang`
