From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper: 20230918 -> 20231117
Date: Sat, 18 Nov 2023 12:35:26 +0000
Message-ID: <268177.c1817497474@nixpkgs.nixlore.dev>
In-Reply-To: <268177@nixpkgs.nixlore.dev>
References: <268177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268177#issuecomment-1817497474
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The benefit here is that we also don't need special handling for `rocmSupport` in every package, so I think this is ultimately beneficial.
