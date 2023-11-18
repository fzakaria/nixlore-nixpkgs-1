From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper: 20230918 -> 20231117
Date: Sat, 18 Nov 2023 11:56:32 +0000
Message-ID: <268177.c1817488637@nixpkgs.nixlore.dev>
In-Reply-To: <268177@nixpkgs.nixlore.dev>
References: <268177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268177#issuecomment-1817488637
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MayNiklas I removed the local cudaSupport flag in favor of the nixpkgs-wide one, that its dependencies rely on. I hope that's fine.
