From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 5.2.0 -> 6.0.5
Date: Sat, 17 May 2025 10:00:25 +0000
Message-ID: <404044.c2888263455@nixpkgs.nixlore.dev>
In-Reply-To: <404044@nixpkgs.nixlore.dev>
References: <404044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404044#issuecomment-2888263455
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa There is a few new dependencies: `portaudio` and three python3 packages `markitdown`, `openai-whisper` and `kokoro` (this one is not packaged in nixpkgs).

Also, `pypdf` has been dropped.
